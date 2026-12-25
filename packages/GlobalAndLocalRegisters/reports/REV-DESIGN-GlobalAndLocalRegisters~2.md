<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45096#issuecomment-8076657122 -->
Review (claude) of 0b738ff

Verdict: accepted

**Source independence:** 31 passages compared with 4 sources (19 passages of OAI26TSF at their locators, 7 files of OAI26lib read against the README's wording of the structures, ECD Remark 4.3, Stacks Tags 09GU, 09GV, 030F, 030M); no sentence shared, longest common run 5 words ("additive on short exact sequences", a forced phrase); largest share OAI26lib, cited in all 15 Locators paragraphs (OAI26TSF in 13); contents compared with OAI26lib (a set of files with no table of contents; the sections follow the order the `*Needs:*` lines force) and with §§10.1–10.3 of OAI26TSF, whose order the layers do not follow: independent.

**Research link:** The delivery class is the formal counterpart of Theorem 10.14 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, and one step of the collection's formal assemblies on zeros and ranks of elliptic L-functions and on finiteness of Ш; this rests on the README's Summary and on OAI26TSF §§10.2–10.3, read here.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, commit 25d68c0), which carries all four headlines (ShelfSpace, Reader, Good, Wire, read here). Field: mathematics (cardinal arithmetic, nonstandard analysis, lattices of subobjects). No author of a source matches the roadmap's author.

**Summary.** The design is accepted. The three findings of the first review are repaired, each checked here against the suppliers' texts and recomputed, and the repaired passages introduce nothing false; the fifteen sections were compared again with the manuscript at its locators, with seven files of the formal library read field by field, and with the suppliers as they stand. There are three small corrections and one format note, none blocking.

Source independence: 31 passages compared with 4 sources (19 passages of OAI26TSF at their locators, 7 files of OAI26lib read against the README's wording of the structures, ECD Remark 4.3, Stacks Tags 09GU, 09GV, 030F, 030M); no sentence shared, longest common run 5 words ("additive on short exact sequences", a forced phrase); largest share OAI26lib, cited in all 15 Locators paragraphs (OAI26TSF in 13); contents compared with OAI26lib (a set of files with no table of contents; the sections follow the order the `*Needs:*` lines force) and with §§10.1–10.3 of OAI26TSF, whose order the layers do not follow: independent.

Research link: The delivery class is the formal counterpart of Theorem 10.14 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, and one step of the collection's formal assemblies on zeros and ranks of elliptic L-functions and on finiteness of Ш; this rests on the README's Summary and on OAI26TSF §§10.2–10.3, read here.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, commit 25d68c0), which carries all four headlines (ShelfSpace, Reader, Good, Wire, read here). Field: mathematics (cardinal arithmetic, nonstandard analysis, lattices of subobjects). No author of a source matches the roadmap's author.

## The findings of the first review

- **F01 (unsigned citations of SimultaneousFeasibilityOfPrices): repaired.** The `*Needs:*` line of 1.2 now ends "SimultaneousFeasibilityOfPrices §§1.1 and 1.3", that of 1.4 reads "SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.4, 1.6 and 1.7", and likewise in 1.3, 2.5, 2.6, 3.7, 3.9, 5.13 and the four Dependencies paragraphs that cite it. The section check now lists that roadmap among those it reads at the head of the open pull request that adds it, and reports no finding (output below). I opened §§1.1–1.7 at that head; each states what is used (table below).
- **F02 (the Check "Legality of the condition" of 4.11): repaired.** The Check now reads "Let V be an object with ⊤ ≠ ⊥ and c the condition "p is standard" on ℕˢ, which is not legal … Then p ↦ (⊤ if c(p), else ⊥) is not legal", with an argument through the dimension, and ends with the case ⊤ = ⊥ as a control. The argument is sound; I recomputed it (adversarial table, row 4.11).
- **F03 (the Check "Zooms go up" of 5.15): repaired.** The Check now asks for "a colour of positive mass m that is moderate at G", takes N = ⌈v(G)/m⌉ and treats the colours that are not moderate separately. Recomputed (row 5.15).
- **C01–C03 and N01 of the first review: applied.** 3.8, 5.13 and "Relation to the manuscript" cite p. 280 (the paragraphs stand at OAI26TSF lines 13965–13994, and page 281 begins at line 13995); clause (v) of the planned section states "#Y ≤ (#D)^ℵ₀ for every metric space Y with a dense subset D"; the pointers into Parts II, IV and V carry the family's section numbers; the two phrases are paraphrased. One instance of the page pattern remains (C01 below).

## C01 — The acyclic diagram of depth Mid is on p. 281 of the manuscript, not pp. 280–281

In the Locators of 4.11 the sentence on the internal acyclic diagram whose local equations one legal family solves is cited as "OAI26TSF §10.2.2 (pp. 280–281)". The passage stands in the paragraph that begins "Consider now an internal acyclic diagram" (OAI26TSF lines 14011–14013), after the page break at line 13995 and after the sentence on five levels that 4.12 rightly cites as p. 281. This is the slip the repair corrected in 3.8, 5.13 and the closing section; write p. 281 here.

## C02 — In 5.15(c) the relation =ₐ stands between quantities of two scales without saying at which it is taken

A chute compares dim and ht of a zone of the high input, whose values lie in the residue field at G′, with those of its image, whose values lie in the residue field at G. The Conventions take =ₐ without subscript "at v(G) for the scale G of the input", and here two inputs are in play, so a reader must go to difference (5) of the closing section ("up to tiny quantities at the lower scale") to learn which. The two readings differ: tiny at G′ implies tiny at G and not conversely. The filed text (§15(c), board issue 41566) writes =ₐ_G, and the library's fields dim_drop and ht_drop are at the value of the lower scale (OAI26lib, FQ/Chute.lean). Would the author write "=ₐ at v(G)" in the two clauses of 5.15(c)?

## C03 — Five suppliers are still cited without the section sign, and that can only be mended when they are roadmap pull requests

HyperfiniteLengthCategories and its Parts II, III and V, and RestrictionSpacesOfStations, are cited on the `*Needs:*` lines and in the Dependencies as "HyperfiniteLengthCategories 2.5", "HyperfiniteLengthCategoriesPartV 1.1", "RestrictionSpacesOfStations 5.17", with no sign. Several of these bare ids are also ids of this roadmap (1.1, 1.2, 1.3, 1.4, 2.5, 2.6, 4.11, 4.12). I tested what the sign would do today: on a copy of the README with the one citation of 1.1 written "HyperfiniteLengthCategories §1.1", the section check reported every citation of that roadmap, signed or bare, as unresolved ("no roadmap has that name"), 22 lines in all, because these suppliers are accepted designs on the board and not yet roadmap pull requests. So the sign cannot be written now without failing the check, and the first review's ruling stands. The stage that ports this roadmap must write the sign on all of them (§ or §§, as for SimultaneousFeasibilityOfPrices) as soon as each supplier has a pull request; until then the five supplier edges are checked by hand only (table below).

## N01 — Two Checks use supplier sections that the supplier contracts do not attribute to their section

The Check of 5.14 on the zero command uses SimultaneousFeasibilityOfPrices §§1.3(c) and 1.7(c), which the contracts list for 1.2 and for 1.3, 1.4, 2.6; the Check of 4.11 uses HyperfiniteLengthCategoriesPartII §2.7(b), listed for 3.7–5.15 in general. Adding "(a Check of 5.14 only)" in the two entries, as is done for HyperfiniteLengthCategories §4.13, would let a reader find every use.

## Verified sound

**Checks run.** Dependency check on the design:

```
candidate: GlobalAndLocalRegisters is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
note: supplier SimultaneousFeasibilityOfPrices of GlobalAndLocalRegisters is not in the merge order; it must be inserted before GlobalAndLocalRegisters
depcheck: 138 roadmaps, 681 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
sections: 0 finding(s) against e02a76eeed47 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

This lane does not elaborate, and a design has no `Suggested.lean`: nothing was elaborated, and the questions on headline statements in Lean and on padding do not arise at this stage.

**Principles.** No route-specific shortcut: 1.1(d) and 2.6(e) are the general forms and the filed clauses stand beside them. No roadmap is re-planned. Supply goes one way: every supplier is on main (DeligneWeightsAndPurity), an open pull request that adds a roadmap (SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets and its Part IV) or an accepted design on the board; consumers are named in prose only. No algorithm, no copied passage, no machine path, no pull-request number or process word in the README or the plan. The plan has 5 layers, 15 targets, 48 tests and one planned addition, whose slug is the only `gap:` prerequisite (of 1.1) and is declared.

**Sources.** OAI26TSF, read at each locator (printed page equal to page position; running heads read on pp. 130, 131, 271, 278, 280, 281): §7.3.2 with Definition 7.5 (p. 130, line 6434); §7.3.3 (p. 131, line 6498); §10.1.1 (p. 271, line 13540); Definition 10.4 with the table hypothesis, the boost 1 + δ, δ = 1/E_15, and the join (p. 273, lines 13619–13626); §10.2.1 on fixed levels of the cumulative hierarchy and the residue field at E = e_50, and Definition 10.8 (p. 277, lines 13827–13843); Definitions 10.9–10.12 and the raw answer function (p. 278); Definition 10.13, the factor 1 − e_15⁻¹, the optional scalar hypothesis and the opening of §10.2.2 with the colength Q (p. 279); Theorem 10.14 and the paragraphs on subobjects, the scalar action, the e_16-Lipschitz degree, supermodularity and the Base-to-Full functor (p. 280, lines 13949–13994); the five levels, the acyclic diagram and Definition 10.15 (p. 281); Definition 10.19 (p. 282); Definition 10.20 (p. 283); §10.3 with the local answer function (p. 290) and the scales e_17, e_13, e_9 and the independence of the two syntaxes (p. 292, lines 14571–14577). One loose page (C01). OAI26lib at commit 25d68c0: FQ/Delivery.lean, FQ/Input.lean, FQ/Good.lean, FQ/Mill.lean, FQ/Plant.lean, FQ/Chute.lean and Low/Compiler.lean read whole; none has `sorry` or an axiom; Input (10 fields), Mill (15 fields beyond the gauge), Plant (11), Zoom (3), Chute (13), Compiler (Fast with its 10 laws), Catalog, Cold, Hot, Pairing, Yield and Delivery agree with 2.5, 5.13, 5.14, 5.15 and 4.12 field by field, hypotheses included (which fields ask fineness, clearness, validity, a mark, d ≥ 0 and moderate, a legal f; the budget +4 in prod, image, kernel and pi; `Chute r m m′` with m the mill of z and m′ that of the high input, as 5.15(c)–(d) say). For the other seventeen files I rely on the first review's field-by-field reading. ECD Remark 4.3 is on p. 20 and bounds the cardinality by λ^ω through Cauchy sequences; Stacks Lemmas 10.5, 10.6, 26.3, 27.3 of the chapter Fields carry the tags 09GU, 09GV, 030F, 030M.

**Library declarations opened at the pins.** Mathlib: `Cardinal.beth`, `beth_zero`, `beth_succ` (SetTheory/Cardinal/Aleph.lean); `Cardinal.mk_set`, `cantor`, `mk_le_of_injective`, `mk_le_of_surjective`, `power_le_power_left`, `sum_le_sum` (SetTheory/Cardinal/Order.lean); `mk_nat`, `mk_sigma`, `mk_arrow` (SetTheory/Cardinal/Defs.lean); `add_le_of_le`, `mul_le_of_le`, `mk_list_le_max` (SetTheory/Cardinal/Arithmetic.lean); `mk_le_aleph0` (SetTheory/Cardinal/Basic.lean); `continuum_power_aleph0` (SetTheory/Cardinal/Continuum.lean); `Cardinal.mk_real` (Analysis/Real/Cardinality.lean); `Function.graph_injective` (Basic/Rel.lean, into `SetRel α β`); `Function.invFun`, `invFun_eq` (Logic/Function/Basic.lean); `mem_closure_iff_seq_limit` (Topology/Sequences.lean, for a Fréchet–Urysohn space); `tendsto_nhds_unique` (Topology/Separation/Hausdorff.lean, for a T₂ space); `UniformSpace.Completion.denseRange_coe`; `PadicComplex` (NumberTheory/Padics/Complex.lean, the completion of `PadicAlgCl p`); `continuum_le_cardinal_of_nontriviallyNormedField` (Topology/Algebra/Module/Cardinality.lean); `IsTranscendenceBasis.lift_cardinalMk_eq_max_lift` (RingTheory/AlgebraicIndependent/RankAndCardinality.lean); `Algebra.IsAlgebraic.cardinalMk_le_max` (RingTheory/Algebraic/Cardinality.lean); `faithfulSMul_iff_algebraMap_injective` (Algebra/Algebra/Basic.lean); `AlgEquiv.lift_trdeg_eq` (RingTheory/AlgebraicIndependent/Basic.lean). Tau Ceti: `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`, `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (FieldTheory/IsAlgClosed/Embedding.lean); `mem_range_algebraMap_iff_fixed`, `exists_algEquiv_apply_eq_add_one`, `restrictNormalHom_surjective_of_isAlgClosed` (FieldTheory/IsAlgClosed/Automorphism.lean); `TauCeti.IntermediateField.isPurelyInseparable_fixedField_top` (FieldTheory/Normal/FixedField.lean); `TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic` (NumberTheory/Padics/Cardinality.lean, for an algebraic extension of ℚ_p). All exist with the stated content. Neither pin has #ℂ_p = 𝔠 or a bound of a space by sequences from a dense subset.

**Supplier citations resolved** (DeligneWeightsAndPurity on main; the three open roadmaps at their heads; the five board suppliers in their accepted designs on the board's main):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.4 | HyperfiniteLengthCategories 1.1 | yes | yes: 1.1(a) has Alphabet_0 = ℕ and Alphabet_(n+1) the subsets | bare id (C03) |
| 2.5–5.15 | HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.8, 4.9–4.12 | yes | yes: testable types and probes of level 3 (3.8); packing (4.12) | bare ids |
| 4.11 (Check) | HyperfiniteLengthCategories §4.13 | yes | yes: (b) [H] is testable and horizonN is a horizon; (c) overspill for legal predicates on ℕˢ; its first Check ends "this predicate is not legal" | Check only |
| 2.5, 2.6, 3.7, 3.9, 5.15 | HyperfiniteLengthCategoriesPartII 1.1, 1.2 | yes | yes: moderate is x ≼_v(G) 1 and tiny x ≺_v(G) 1; closure under sums and differences; moderate at G gives moderate at G′ ≥ G | |
| 3.7, 3.8, 4.11, 5.13 | HyperfiniteLengthCategoriesPartII 2.6, 2.7, 4.10, 4.12 | yes | yes: 2.7(b) a legal residue family on a testable type is res∘g with g internal and moderate; 2.7(d) small types; 4.12(a) "Small at G implies small at every G′ ≥ G"; 4.12(d) res(\|I\|ₕ) > 0 | |
| 3.8, 4.11, 4.12, 5.13–5.15 | HyperfiniteLengthCategoriesPartIII Conventions, 1.2, 2.4, 2.6, 2.7, 3.9, 4.15, 4.16 | yes | yes: 1.2(b) lists the seven identities without families and the eight with; 1.2(c) a signature has every G-small arity; 3.9(c) dim U = dim of the zone minus dim den, = 0 exactly for U = ⊥; 4.16(d) joins | |
| 1.3–2.6, 3.10, 4.12, 5.13 | HyperfiniteLengthCategoriesPartV 1.1–1.4, 3.11 | yes | yes: 1.1(c) the parameter triple (ν, ρ, γ); 1.2(a) support "on the worlds w with card w ≤ ν and t ⊆ w" if full holds; 1.2 Check: evaluation at a world has fullness False; 1.3(d) the master oracle has fullness ready; 1.4(d) Good(t, w) at ν and monotonicity when full holds; 3.11(b) boxed | supports 2.6(e) |
| 1.2–5.13 | SimultaneousFeasibilityOfPrices §§1.1–1.7 | yes | yes: 1.1(a) mass ≥ 0, vol = Σ mass, Label = (Rep → Sig); 1.1(d) a clock has finitely many places; 1.3(b)–(c); 1.5(a) J ≤ l, l^32 ≤ L, G^64 ≤ M, 1 ≤ B ≤ l; 1.7(a) fits, Clamp; 1.7(b) Blanket; 1.7(f) Cap; 1.7(h) the contract | open pull request |
| 1.1, 1.2, 3.10 | PressureLawsAndTaggedPackets §§1.4, 1.6 | yes | yes: W(A) is a set of maps ℤ → A with ghost_j(x) = x(j), A_inf = W(ℂ_p) | open pull request |
| 1.2, 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: clause (o); its Check has the indicator of 0 on ℤ/3 | open pull request |
| 4.12, 5.13, 5.14 | RestrictionSpacesOfStations 2.8, 5.17 (5.18(c), 5.19(a) in Checks) | yes | yes: 2.8(a) ρ_t(x) = x for t ≤ 0, x ∈ pull(U, t, V) exactly when x ∈ U and ρ_t(x) ∈ V; 5.17(b) a gauge for labels light at G with δ, lip, ht; 5.18(c); 5.19(a) ht(0) = 0 | bare ids |
| 1.1 | DeligneWeightsAndPurity §0.5 and the section planned at the end of Layer DWP.0 | §0.5 yes; the section is planned | Layer DWP.0 ends at 0.19 on main | planned addition |

Compared only, resolved: BooleanCircuitsAndBitArithmetic Conventions ("Selectors": sel(a, u, v) = (a ∧ v) ∨ (¬a ∧ u)), §1.2 (subfunctions: inputs replaced by coordinates or constants), §1.3 (composition), §3.4 (a layered run A(t + 1, i) from A(t, ·)); BelyiMaps §10.5; PerfectoidSpaces P6.2.

**The planned addition** (`dwp-cardinality-embeddings-fixed-fields`). Its supplier is on main, has the layer the entry names, and the README lists the section under that supplier as one the package adds. The three clauses are general (a first-countable Hausdorff space; an integral domain; any subfield), are true (table, last row), and are stated nowhere: no roadmap on main or in an open pull request and neither pin states them, and the special cases that exist (Tau Ceti for a countable ring and for a perfect subfield; PerfectoidSpaces P6.2; BelyiMaps §10.5) are named as such.

**Adversarial table** (values computed in this round).

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(f) | κ = ℵ₀; List(Fin 1); Set ℝ; ℕ → ℝ; A_inf | ℵ₀ + ℵ₀ = ℵ₀·ℵ₀ = ℵ₀; #List(Fin 1) = ℵ₀ = max(ℵ₀, 1); #Set ℝ = 2^𝔠 > 𝔠 = ℶ_1, ≤ ℶ_2; 𝔠^ℵ₀ = 𝔠; A_inf ⊆ (ℤ → ℂ_p), so #A_inf ≤ 𝔠^ℵ₀ = 𝔠: level 1, hence level 2 | holds | none |
| 1.2(c), (e) | probe read with admitted label ℓ; f = parity on {0, 1, 2}; book false | the line (i, φ) with lab(i) = ℓ has the read itself as test; fibre map 0, 2 ↦ {0, 2}, 1 ↦ {1}, the partition of f; with book false only exact reads are admitted and Key = ∅ covers | holds | none |
| 1.3(b) | starts 0 and test 0, any context; token of volume 0 | Clamp(·, 0) holds, \|quote\| ≤ 0·M^20 = 0; 0 ≤ spend ≤ Γ^3·0 = 0 | holds | none |
| 1.4 | the level count; card w > M; t ≠ t′ with one screen | 6, 7, 8, 9 ≤ 32; with level n: n + 3 ≤ 32 exactly for n ≤ 29; nothing is asked at such w; digest(x_w) ∈ screen(pre(post t)) = screen(t), and t is requested, so (b) applies to t | holds | none |
| 2.5 | the scale 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ Γ, Γ^64 ≤ M; A = 1 | l ≤ l^32 as l ≥ 1, Γ ≤ Γ^64 as Γ ≥ 1; 1 ≺ J is "J infinite"; d = 1/l ≥ 1/L ≥ v(G)^(−n): not tiny, res d > 0 | holds | none |
| 2.6(a)–(e) | observer f ↦ f(blank), fullness False; a triple with ν ≤ M | for f = 0 on Done and 1 elsewhere, (b) would give 1 ≤ₐ 0 when Done(t, blank) fails; M ≥ Γ > v(G)^n gives 1/M < v(G)^(−n); Good({x}, w) at ν gives card w ≤ ν ≤ M and x ∈ w | holds when full holds, as (e) asks | none |
| 3.7 | I = ∅; I = ℕˢ; two registers | vol = 0; pi₀ is the empty shape; vol(pair) = v + v′, moderate | holds | none |
| 3.8 | I = [2], p = {0} | subtotal_{0,1}(x) = x_0 + x_1 = eval_1 + subtotal_{0}; the rule subtotal_(p+i) = subtotal_p gives codiag = 0, and codiag∘single_0 = 0 ≠ id; 7 + 8 identities, the fifteen of the supplier | holds | none |
| 3.9 | nil; x fine, y not | count = cap = cost = 0; count(y) = count(prod) − count(x), a difference of moderate elements if prod were fine | holds | none |
| 3.10 | one slot, one repetition, m = 2, N = ℤ; wait(ex(0, id), −1); indicator of 0 on ℤ/3 | Label = (Rep → Sig) ≅ ℤ/2; code(1 + 1) = code(0) = 0 ≠ 2; depth 0 − (−1) = 1 > 0; f(1) = f(2) = 0 but f(1 − 1) = 1, f(1 − 2) = 0 | holds | none |
| 4.11, Check on legality (repaired) | V with dim V > 0; V with num = den; c ≡ true | dim of the family is dim V at standard p, 0 elsewhere; g internal on [horizonN] with res∘g equal to it: g − val(dim V) tiny at standard i, so g > val(dim V)/2 (not tiny, as res of it is dim V/2 ≠ 0); g tiny elsewhere, so g < val(dim V)/2; the internal predicate "some i of value k has g(i) > val(dim V)/2" holds at every std(n) (std(n) < horizonN) and at no larger k, against overspill; num = den: Sub V = {⊥}; c ≡ true: const ⊤, legal | holds with ⊤ ≠ ⊥ | none |
| 4.12 | Readout(0, W); a hot compiler | r = 0: every t.eval is 0, res 0 = 0, so Readout exactly when W(i, 0) for all i; Fast(d) ⇒ Fast(0) ⇒ Fast(e) for e ≥ 0 | holds | none |
| 5.13 | f = c on nonempty small Ω; the empty register; U = ⊥ | Σ c = res(\|Ω\|ₕ)·c, mean = c; dim U ≤ res 0 = 0, so U = ⊥; cash reads val(−2·lip·ask) ≤ₐ S | consistent | none |
| 5.14 | t = 0; d = 0; stereo(0, 0) | the beam has starts 0 and test 0: value 0 at every world by 1.3(b), and at good worlds by the zero law, its context having only seeds after offer and fewer than M ≤ M^5 slots; (iv) with (viii) reads 0 =ₐ val(0); pull(U, 0, V) = U ⊓ V; red_p(zone x × zone y) = red_p(zone x) × red_p(zone y) | consistent | none |
| 5.15, Check "Zooms go up" (repaired) | G′ < G; m = 1; m = Γ; every positive mass not moderate | v(G) is not moderate at G′ (G′ < G is 1 ≺_v(G′) v(G)); m = 1: N = ⌈v(G)⌉, volume in [v(G), v(G) + 1), moderate at G, at least v(G), so not moderate at G′; m = Γ > v(G): N = 1, volume Γ, no register; all such: a register has only slots of mass 0, volume 0 | holds with m moderate at G | none |
| 5.15(b)–(d) | G′ = G | high input z, up = fold = spread = id, the identity is a chute | holds | C02 (which scale =ₐ is at) |
| planned (v)–(vii) | ℝ ⊇ ℚ; Y = D = ∅; discrete Y; indiscrete Y; ℚ̄ and the closure of ℚ(x); 𝔽_p(t) | ℵ₀^ℵ₀ = 𝔠 = #ℝ; 0 ≤ 0^ℵ₀ = 0; #Y ≤ #Y^ℵ₀; 1^ℵ₀ = 1 < #Y; κ = ℵ₀ is not > max(ℵ₀, ℵ₀), degrees 0 and 1; (t^(1/p))^p = t ∈ k and t^(1/p) ∉ k; characteristic 0: q = 1, fixed field k | holds | none |

The four headline theorems of the Summary are the rows 1.1, 1.4, 2.6 and 3.8; each is stated in the Summary with the hypotheses of its section.

**Duplication and ownership.** A search of main and of every open roadmap pull request for levels of cardinality, price readers, depth completeness, compiler pairings, #ℂ_p = 𝔠 and the bound (#D)^ℵ₀ found no statement of them; the pins have none of this roadmap's objects. No roadmap on main is re-planned and no id is dropped. The overlap facts list no other pull request that changes this roadmap and no cited id that an open pull request drops.

Overlap check: read SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII (and PressureLawsAndTaggedPacketsPartIV); no roadmap on main and none by results is listed; nothing shared: tables, palettes, scales and the contract are SimultaneousFeasibilityOfPrices' (its Part II restates them in its Layer 0 as that base's), tests and their order PressureLawsAndTaggedPackets' and its Part IV's, and this design cites them; none of the three mentions price readers, spines, qualified tests or registers, and SimultaneousFeasibilityOfPrices names this roadmap as a planned consumer.

**Completeness.** Every section has a status, its hypotheses, a locator and a `*Needs:*` line; every layer its Dependencies. The layers are named by their mathematics and the README does not say it follows a source. The order is forced: 1.2 needs 1.1, 1.3 needs 1.2, 1.4 needs 1.1–1.3, 2.5 needs 1.3, 2.6 needs 2.5, 3.7 needs 2.5, 3.10 needs 2.6 and 3.9, 5.13 needs 4.11, 5.15 needs 4.12; Layer 4 needs nothing of Layers 1–3 and stands before the layer that first uses it. The 48 Checks were read again; the two the repair changed are true, and I found no other that fails in a degenerate case (the Checks of 1.3, 2.5, 2.6, 4.12, 5.13 and 5.14 were recomputed, rows above).

Downstream use: the delivery class (5.15(d), which GlobalAndLocalRegistersPartV constructs), 6 clauses: every input z → 2.5; a yield → 5.15(a), with plant → 5.14, mill → 5.13, gauge → RestrictionSpacesOfStations 5.17(b) at sig(z) → 3.8; compiler pairing with A that of z → 4.12(f); every zoom → 5.15(b); a chute from the mill of the high input to that of z → 5.15(c).
Downstream use: existence of price readers (1.4), 5 clauses: palette with countably many keys → SimultaneousFeasibilityOfPrices §1.6(c); auxiliaries of level 6 → 1.1; book with spines → 1.2(b), (d); the contract → SimultaneousFeasibilityOfPrices §1.7(h); a price reader → 1.3(a).
Downstream use: evaluation against good worlds (2.6(d)–(e)), 5 clauses: input → 2.5; observer whose fullness holds, at a triple → HyperfiniteLengthCategoriesPartV 1.2(a); ν ≤ M → 2.6(e), and width ≤ M → 2.5 for an eye; bounded internal reader → HyperfiniteLengthCategoriesPartV 1.4(c); good world → 2.6 with 1.3(c).

Filed text: 17 sections compared (the preamble on scope, statuses, ownership and conventions, and §§1–16, board issue 41566); departures: none. Statuses are as filed (T1 for §§1, 2, 4–8, 3(b), 9(c), 10(i)–(iii), the statements of §§11 and 15(b); definitions elsewhere); the headline of §15 is carried as the citation of its owner, GlobalAndLocalRegistersPartV; the filed citations are carried under the suppliers' present numbering, by the table of the Conventions; the end goal of the filed "Why it matters" opens the Summary. Beyond the filed text and checked: 1.1(d)–(f), 2.6(e), the first-countable form of (v), the Checks, and the table of suppliers' numbering.

## Not verifiable

- Seventeen of the 24 library files the README restates were not read in this round (only the seven named above); for them the first review's reading stands.
- The five board suppliers are accepted designs, not yet roadmap pull requests: the section check cannot read them (C03), and they can still change before this roadmap is packaged.
- What the later Parts and the roadmaps under "Downstream consumers" use was checked only as far as their existence on the board and, for SimultaneousNearMinimizers, its filed citation of 1.1(a)–(b).
- That inputs exist (the last Check of 5.15 speaks of "the inputs that exist") is not a statement of this roadmap and was not checked.
- Nothing was elaborated: this lane does not elaborate and the design has no Lean file.

## Source issues

- **Gap** in Stacks at Tag 030M (Lemma 27.3 of the chapter Fields): the source says that a normal extension has a purely inseparable fixed field of its automorphism group, with the proof's details omitted; it should give the argument; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0b738ff2b3d73d50720a95ad52dd0e9a7dd40c9d", "job": "REV-DESIGN-GlobalAndLocalRegisters~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
