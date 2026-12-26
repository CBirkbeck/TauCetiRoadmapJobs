<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45771#issuecomment-8080355635 -->
Red team round 1 pass a (claude) of 2612155

Verdict: needs_changes

**Source independence:** 19 passages compared with 4 sources (OAI26TSF, OAI26lib, ECD, Stacks), none shared beyond standard phrases of at most five words; largest share OAI26lib, 15 of the 15 Locators lines against 17 mentions of OAI26TSF; contents compared with the file list of OAI26lib's folder EllipticRank/FQ: the sections merge and split its files (Frame, Good and Bounded each feed two or three sections; 4.11 and 4.12 come from two other folders) and their order is the one the needs lines force (1.1 → 1.2 → 1.3 → 1.4; 1.3 → 2.5 → 2.6; 2.5 → 3.7 → 3.8; 3.9 → 3.10; 4.11, 4.12 → 5.13 → 5.14 → 5.15): independent.

**Research link:** The delivery class is the library counterpart of Theorem 10.14 of OpenAI's 2026 preprint on the finiteness of Tate–Shafarevich groups, and is one input of that collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; this rests on the README's Summary and on OAI26TSF §10.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (OpenAI Math Release, repository openai/math, not refereed, verified from the files), which carry every headline. Field: mathematics (cardinal arithmetic, nonstandard analysis, arithmetic). The added cardinal and field statements are textbook facts (Stacks project; Mathlib).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "1/M is tiny" of 2.6 says that, with only Γ > 1, 1/M could be a positive standard real; at an input 1/M is always infinitesimal, and what can fail is tininess at G

   A reader takes from this Check that the hypothesis 1 ≺_v(G) Γ is what makes M infinite, and so misreads what the hypothesis is for. In the Check of 2.6 (README line 243) the counterfactual keeps the other fields of the input. Among them is 1 ≤ A ≺ J, which 2.5(a) turns into 1 ≺ J, that is J > 2^n for every standard n. The scale inequalities of SimultaneousFeasibilityOfPrices §1.5(a) (10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M, with its G written Γ here), transferred as in the route of 2.5, give M ≥ Γ ≥ L ≥ l ≥ J. So M is infinite and 1/M is a positive infinitesimal whatever is assumed of Γ against v(G); it is never a positive standard real. What the hypothesis 1 ≺_v(G) Γ adds is that M is not moderate at G: without it M may be moderate at G (a scale G at which M is moderate satisfies "L moderate at G", since L ≤ M), and then 1/M ≥ v(G)^(−n) for some standard n, so 1/M is infinitesimal but not tiny at G, and the route of (b) gives only ω.eval f < f(w) + 1/M, which is not ω.eval f ≤ₐ f(w).

   Smallest repair: replace the second half of the Check by "without 1 ≺_v(G) Γ, M could be moderate at G; 1/M would then be infinitesimal (M ≥ J is infinite by 2.5) but not tiny at G, and (b) would give ω.eval f < f(w) + 1/M only". Tested on the refuting instance: with M moderate at G, 1/M ≥ v(G)^(−n) for some n, so the corrected sentence holds, and the original ("a positive standard real") fails because 1/M ≤ 1/J < 1/n for every standard n.

**Summary.** One finding (R01, P2): a Check of 2.6 asserts something false about the sizes at an input. Six small corrections and two format notes, none blocking. The definitions of Layers 1–5 agree field by field with the formal library files I opened, every library declaration named in the README and in the supplier addition exists at the pins, the manuscript locators I opened hold, and the supplier addition (DeligneWeightsAndPurity §0.20) is true as stated.

## C01 — The Dependencies paragraph of Layer 1 says that clause (e) of 1.1 needs Mathlib only, but (e) is a statement about the alphabets of HyperfiniteLengthCategories §1.1(a)

In the Dependencies of Layer 1 (line 175), "its clauses (d) and (e) need Mathlib only" holds for (d); (e), #Alphabet_n = ℶ_n, needs the definition of Alphabet_n, which the same paragraph has just cited from HyperfiniteLengthCategories 1.1. An implementer reading the sentence would look for Alphabet_n in Mathlib. Say "its clause (d) needs Mathlib only, and (e) needs Mathlib and the alphabets".

## C02 — The needs line of 1.1 cites the added supplier section by its layer and a description, while the route, the Dependencies paragraph and the supplier contracts cite it as DeligneWeightsAndPurity §0.20

In the needs line of 1.1 (line 72) the item reads "DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities through dense subsets, …)". The route of (c) (line 67), the Dependencies of Layer 1 (line 175) and the supplier contracts (line 680) all write §0.20, and the unit under `additions/` carries that id (the next free one after §0.19 on main, which I checked). One section cited two ways makes a reader look for two things, and a citation of a layer when one section is used hides which statement is needed. Write "DeligneWeightsAndPurity §0.20" on the needs line as well.

## C03 — Three of the five theorems of `Suggested.lean` follow from one or two declarations of the pinned libraries, so as acceptance tests they ask an implementer for nothing

`HasLevel.list` is `(Cardinal.mk_list_le_max α).trans (max_le (Cardinal.aleph0_le_beth _) h)`: `Cardinal.mk_list_le_max` (Mathlib/SetTheory/Cardinal/Arithmetic.lean) gives #(List α) ≤ max ℵ₀ #α and `Cardinal.aleph0_le_beth` (Mathlib/SetTheory/Cardinal/Aleph.lean) the other bound. `HasLevel.set` is `Cardinal.mk_set` and `Cardinal.beth_succ` rewritten, then `Cardinal.power_le_power_left`. `hasLevel_padicComplex` is the pinned Tau Ceti's `TauCeti.mk_le_continuum_of_secondCountableTopology` (TauCeti/Topology/Bases.lean) applied to ℂ_p, whose separability is the instance `PadicComplex.separableSpace` (TauCeti/NumberTheory/Padics/Complex/Basic.lean), followed by `Cardinal.beth_one` and `Cardinal.beth_le_beth`; `TauCeti.Padic.cardinalMk_eq_continuum` (TauCeti/NumberTheory/Padics/Cardinality.lean) proves #ℚ_p = 𝔠 by exactly this pattern, and the README's own scope section notes this route. I read the declarations at the pins and did not run Lean. Repair: delete these three from `Suggested.lean`; the README keeps 1.1(b) and 1.1(c) as they stand. `HasLevel.sigma` and `HasLevel.arrow` need a few steps of cardinal arithmetic with universe lifts and are not covered by this remark; whether a file that keeps only those two and the definition is worth having is the author's choice (a file that states nothing and says why is also correct).

## C04 — In 4.12(b) the clause (image, kernel) does not say that the family of arrows f is legal, which the library's field requires

In 4.12(b) (line 427) the hypotheses read "legal wires a, b and arrows f over P"; the adjective can be read as applying to the wires only. The library's field `imageKer` (OAI26lib, EllipticRank/Low/Compiler.lean, structure `Compiler`) has the hypothesis `Legal f` beside `Legal a` and `Legal b`. Read without it, the clause asks more of a compiler than the library's structure does, and the class would differ from the one GlobalAndLocalRegistersPartV constructs a term of. Write "legal wires a, b and legal arrows f over P". The filed text (§12(b), board issue 41566) has the same ambiguity, so this is its precise form and no departure.

## C05 — The added unit DeligneWeightsAndPurity §0.20 does not name PerfectoidSpaces §P6.2, which states the completion case of its clause (v) from the same source

PerfectoidSpaces §P6.2 on main owns `completion_cardinality_bound` (TauCetiRoadmap/PerfectoidSpaces/README.md, "Completion cardinality"; `Suggested.lean`, Layer P6): for a Hausdorff first-countable uniform additive group G with a dense subset of size ≤ λ, #Completion(G) ≤ λ^ℵ₀, by the sequence argument of [ECD] Remark 4.3, p. 20. Clause (v) is the same argument for a dense subset of any first-countable Hausdorff space, and gives P6.2 when applied to the image of the dense subset in the completion. The consumer's README says this under "Compared, not used in any route" (line 605), but the unit that goes into DeligneWeightsAndPurity does not, so a reader of the supplier sees two sections with one proof and no link. Add one sentence to the unit's route of (v): "PerfectoidSpaces §P6.2 is the case of the completion of a first-countable Hausdorff uniform additive group." No statement changes.

## C06 — The first sentence of clause (vi) of the added unit is, as a statement, the pair of a pinned Tau Ceti theorem and a Mathlib theorem

The equivalence in (vi) (an isomorphism g with g∘i = j exists exactly when the transcendence degrees agree) is `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` (TauCeti/FieldTheory/IsAlgClosed/Embedding.lean, for a commutative ring acting faithfully) together with `AlgEquiv.lift_trdeg_eq` (Mathlib/RingTheory/AlgebraicIndependent/Basic.lean); the unit's route says so. What the unit adds is the cardinal clause for #L = #M = κ > max(#K, ℵ₀) with K uncountable (the pinned `TauCeti.IsAlgClosed.exists_ringEquiv_extend` has it for countable K). So that an implementer does not take the equivalence for work to be done, mark it in the statement as cited ("By Tau Ceti … and Mathlib …, some field isomorphism … if and only if …; prove that this holds when …").

## N01 — Checks of 4.11 and 5.14 use sections that their needs lines do not list and that are not marked as used by the Check only

The Check "The zero command, two ways" of 5.14 uses 2.6(d) of this roadmap; the needs line of 5.14 lists 3.10 and 5.13 (2.6 is reached through 3.10). The Check "Legality of the condition" of 4.11 uses HyperfiniteLengthCategories §4.13 and HyperfiniteLengthCategoriesPartIII §2.6(e); the supplier contracts mark §4.13 as used in a Check only, the needs line does not mention either.

## N02 — The reference entry for Tag 030M describes more than the tag's statement

The References (line 686) describe Tag 030M as "for a normal extension, the fixed field of the automorphism group is purely inseparable". The lemma states the existence of a purely inseparable subextension E_insep with E/E_insep Galois; that E_insep is the fixed field is the first line of its proof (Stacks line 1763). "030M (a normal extension is Galois over a purely inseparable subextension, the fixed field of its automorphisms)" would match the tag.

## Tables of the pass

### Declarations of Suggested.lean

The file has no `variable`, `include` or section binder; every binder is in the declaration's own signature. I compared the elaborated type of each declaration with its README statement; they agree, and I changed no file.

| declaration | context | README | values computed | result |
| --- | --- | --- | --- | --- |
| `HasLevel` (def) | `α : Type u`, `n : ℕ`; body `#α ≤ ℶ_n` in universe u | 1.1, 1.1(e) | n = 0: ℶ_0 = ℵ₀, so countability; α = ℝ: 𝔠 ≤ ℵ₀ false at n = 0, 𝔠 ≤ ℶ_1 = 𝔠 true at n = 1; α empty: 0 ≤ ℶ_n true | agrees with 1.1 through (e) |
| `HasLevel.sigma` | `α : Type u`, `β : α → Type v`, conclusion in `max u v` | 1.1(b) | α = β a = ℕ, n = 0: ℵ₀·ℵ₀ = ℵ₀; α = ℝ with fibres ℝ, n = 1: 𝔠·𝔠 = 𝔠; α empty: 0 | true |
| `HasLevel.list` | `α : Type u` | 1.1(b) | α = Fin 1, n = 0: #List = ℵ₀ ≤ ℵ₀; α empty: 1 ≤ ℵ₀ | true; padding (C03) |
| `HasLevel.set` | `α : Type u` | 1.1(b) | α = ℝ, n = 1: 2^𝔠 = ℶ_2; α empty: 1 ≤ ℶ_1 | true; padding (C03) |
| `HasLevel.arrow` | `α : Type u`, `β : Type v` | 1.1(b) | α = β = ℝ, n = 1: 𝔠^𝔠 = 2^𝔠 = ℶ_2; α empty: 1; β empty, α nonempty: 0 | true |
| `hasLevel_padicComplex` | `p : ℕ`, `[Fact p.Prime]`, `1 ≤ n` | 1.1(c) | p = 2, n = 1: #ℂ_2 = 𝔠 = ℶ_1; n = 0 excluded by the hypothesis, and false there | true; padding (C03) |

### Statements of the README

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b) | n = 0, 1; ℝ, ℕ, Fin 1, empty type | #ℝ = 𝔠 > ℵ₀; #List(Fin 1) = ℵ₀; #Set ℝ = 2^𝔠 > 𝔠 | true | none |
| 1.1(c), (f) | A_inf ⊆ (ℤ → ℂ_p) | (c): level of ℤ → ℂ_p from (b) is 2; (f): 𝔠^ℵ₀ = 𝔠 = ℶ_1 | both true, (f) sharper | none |
| 1.1(d) | κ = ℵ₀, 𝔠; α empty in α → β | κ + κ = κ·κ = κ; #(α → β) ≤ κ^κ = 2^κ; empty α gives 1 ≤ 2^κ | true | none |
| 1.1(e) | n = 0, 1 | ℵ₀ = ℶ_0; 2^ℵ₀ = ℶ_1 | true | C01 on the Dependencies sentence |
| 1.2(b), (d) levels | Ω finite, Key of level 6 | Ω → Set Ω finite; Σ over Key of maps into a value group of level 6: level ≤ 7; modes finite since a clock has finitely many places (SimultaneousFeasibilityOfPrices §1.1(d)) | level 7 holds as an upper bound | none |
| 1.2(c) | parity map on {0, 1, 2} | fibre map 0, 2 ↦ {0, 2}, 1 ↦ {1}: same partition as f | true | none |
| 1.2(e) and its Check | a context with slot index type not of the form Fin n | the table 0 on rendered queries and 1 elsewhere takes values 0 and 1 on two reindexed queries | Check true; Invariant needed | none |
| 1.3(b) | empty query; token of volume 0 | d = 0 gives |quote| ≤ 0·M^20 = 0; 0 ≤ spend ≤ Γ^3·0 | true, from Blanket and Cap of SimultaneousFeasibilityOfPrices §1.7(b), (f) | none |
| 1.4 | levels; two tickets with one screen; world of more than M tickets | tokens ⊕ auxiliaries: 6; codes 7; digests 8 (codes → ℝ); sets of digests 9 ≤ 32; with level n: n + 3 ≤ 32 iff n ≤ 29; menus are recorded in the digest, so Prices on unqualified tests needs no table value | true | none |
| 2.5 | A = 1; J finite | J ≼ 1 ≤ A contradicts A ≺ J; l ≤ l^32 needs l ≥ 1, which holds as l ≥ J > 1; Γ ≤ Γ^64 needs Γ ≥ 1, from 1 ≺_v(G) Γ | true | none |
| 2.6(b)–(d) | c = ω.eval f − 1/M; evaluation at the empty world with fullness False | contradiction ω.eval f ≤ ω.eval f − 1/M with M > 0; 1/M < v(G)^(−n) as M ≥ Γ > v(G)^n; the reader 0 on Done and 1 elsewhere gives 1 ≤ₐ 0 | true; fullness needed | none |
| 2.6 Check "1/M is tiny" | Γ moderate at G | M ≥ J infinite in every case, so 1/M infinitesimal, never standard | false sentence | R01 |
| 2.6(e) | triple with ν ≤ M | Good({x}, w) gives card w ≤ ν ≤ M; monotonicity of HyperfiniteLengthCategoriesPartV §1.4(d) is stated at a fixed triple with "if full holds" | true | none |
| 3.7 | I empty; I = ℕˢ; a shape of volume Γ | empty product has volume 0; pi₀ over ℕˢ is the empty shape; Γ not moderate, so focus gives the empty register | true | none |
| 3.8 | I = [2], p = {0} | subtotal_p(x_0, x_1) = x_0; codiag = x_0 + x_1; the rule subtotal_(p+i) = subtotal_p would give codiag = 0 against codiag∘single_0 = id | true | none |
| 3.9 | x fine, y not fine | count(prod) − count(x) = count(y) not moderate | true | none |
| 3.10 | Label = ℤ/2 named by ℤ; wait(t, −1); indicator of 0 on ℤ/3 | code(1 + 1) = 0 ≠ 2; shift by +1 gives depth 1 > 0; f(1) = f(2) = 0 but f(1 − 1) = 1, f(1 − 2) = 0 | true; the last agrees with the Check of PressureLawsAndTaggedPacketsPartIV §1.1 | none |
| 4.11 | D = 0; c true everywhere, false everywhere; c = "p is standard" | no t < 0; (f ⊓ ⊤) ⊔ (g ⊓ ⊥) = f; dimension dim V at standard p and 0 elsewhere contradicts overspill | true | none |
| 4.12 | Readout of the zero family; hot budgets | r = 0 gives W(i, 0); Fast(d, Z) ⇒ Fast(0, Z) ⇒ Fast(e, Z) for e ≥ 0 | true; compared with the library's `Compiler`, `Catalog`, `Cold`, `Hot`, `Pairing` | C04 |
| 5.13 | constant on a nonempty Ω; empty register; U = ⊥ | mean(c) = res|Ω|·c/res|Ω| = c; dim U ≤ res 0 = 0 so U = ⊥; (vi) at ⊥ reads val(−2·lip·ask) ≤ₐ S | true; fields agree with the library's `Mill` | none |
| 5.14 | t = u = 0; d = 0; stereo(0, 0) | meter(p, x, 0) = 0 at good worlds by LocalCore, p(c, v, 0, 0) = 0 exactly; pull(·, 0, ·) is the meet as ρ_0 = id; product law of reductions | true; fields agree with the library's `Plant` | N01 |
| 5.15 | G′ = G; G′ < G with a colour of moderate positive mass; all positive masses not moderate | identity chute; N = ⌈v(G)/m⌉ gives v(G) ≤ N·m < v(G) + m; otherwise every register has volume 0 | true; fields agree with the library's `Zoom`, `Chute`, `Yield`, `Delivery` | none |
| §0.20(v) (addition) | ℝ ⊇ ℚ; an indiscrete space with more than 𝔠 points; D empty | 𝔠 = ℵ₀^ℵ₀; a point is dense, 1^ℵ₀ = 1 < #Y; Y empty, 0 ≤ 0 | true; Hausdorff needed | C05 |
| §0.20(vi) (addition) | K = ℚ, L = ℚ̄, M the algebraic closure of ℚ(x); #L = κ > max(#K, ℵ₀) | degrees 0 ≠ 1, no isomorphism; an algebraic L has #L ≤ max(#K, ℵ₀), so the basis is nonempty and has κ elements | true | C06 |
| §0.20(vii) (addition) | characteristic 0; k = 𝔽_p(t); z transcendental | q = 1: fixed field k; t^(1/p) fixed and not in k; z ↦ z + 1 | true | none |

### Supplier citations of the needs lines

"Board" means the roadmap's README on the board (its design, for the four parts of HyperfiniteLengthCategories and for RestrictionSpacesOfStations, which are neither on main nor in an open pull request and are earlier in the merge order); "head" the head of the open pull request that adds the roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 1.1 | board, §1.1(a) | yes: Alphabet_0 = ℕ, Alphabet_(n+1) the subsets | |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | head | yes: A_inf = W(ℂ_p) ⊆ (ℤ → ℂ_p), ghost_j(x) = x(j) | |
| 1.1 | DeligneWeightsAndPurity §0.5 | main | yes: clause (iii), #ℚ̄_ℓ = 𝔠 | used through §0.20 |
| 1.1 | DeligneWeightsAndPurity Layer DWP.0 (the added section, §0.20) | the unit under `additions/`; id 0.20 free on main | yes: clause (v), #ℂ_p = 𝔠 | C02 |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | head | yes: reads, tests, determination, Can, ≤ | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes: clause (o), ex(d, f) ≤ T iff T determines f at depth d; sum rule | |
| 1.2 | SimultaneousFeasibilityOfPrices §§1.1 and 1.3 | head | yes: contexts, queries, tables; reindexings, both clauses of Invariant | |
| 1.3 | SimultaneousFeasibilityOfPrices §§1.2, 1.5, 1.6 and 1.7 | head | yes: offer; scale; palettes; Blanket with d·M^20, Cap with G^3·vol, joints, tickets, Holds | |
| 1.3 | HyperfiniteLengthCategoriesPartV 1.1 | board | yes: tickets in Alphabet_32, worlds, readers | |
| 1.4 | SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.4, 1.6 and 1.7 | head | yes: finite colours, tokens and forks, prices from a table, the contract for sets of at most M tickets | |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.1 | board | yes | |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.5 and 1.6 | head | yes: J ≤ l, l^32 ≤ L, G^64 ≤ M, 1 ≤ B ≤ l, disc = 1/l; rolls | |
| 2.5 | HyperfiniteLengthCategories 2.4 | board | yes: standard internal types (c) | |
| 2.5 | HyperfiniteLengthCategories 2.5 | board | heading and subject (transfer, ★); clauses not opened | |
| 2.5 | HyperfiniteLengthCategories 3.8 | board | yes: testable types (b) | |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | board | yes: definitions of ≼_g, ≺_g, ≤ₐ_g, =ₐ_g | |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | board | yes: scales, v(⊥) = 2, moderate and tiny | |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.12 | board | yes: light sets (a) | |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.1 | board | yes: width in (c) | |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.2 | board | yes: ready (d) | |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | head | yes: Holds at menu(m) is Prices(E, m, p) | |
| 2.6 | HyperfiniteLengthCategories 2.5 | board | heading and subject | |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | board | definitions read; clause (b) on the laws not opened | |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | board | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.1 | board | yes: internal singletons fit (d) | |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.2 | board | yes: observers with a fullness at a fixed triple; the Check on evaluation at one world | |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.4 | board | yes: (b) linearity and constants, (c) bounded readers, (d) monotonicity along Good(t, w) when full holds | |
| 3.7 | SimultaneousFeasibilityOfPrices §1.1 | head | yes: vol additive on products and indexed products | |
| 3.7 | HyperfiniteLengthCategories 2.5 | board | heading and subject | |
| 3.7 | HyperfiniteLengthCategories 3.6 | board | yes: Dyn and box (d); internal finiteness by its title | |
| 3.7 | HyperfiniteLengthCategories 4.11 | board | heading and clause (a) title | |
| 3.7 | HyperfiniteLengthCategories 4.12 | board | yes: packing (a), packs of plots (b) | |
| 3.7 | HyperfiniteLengthCategoriesPartII 1.2 | board | yes: (d) | |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.6 | board | yes: val has moderate values (a) | |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.7 | board | yes: small = internally finite with moderate cardinality (d) | |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.10 | board | yes: hsum_s f | |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.12 | board | yes: hsum_s g =ₐ val Σ_s f (b) | |
| 3.8 | HyperfiniteLengthCategories 2.5 | board | heading and subject | |
| 3.8 | HyperfiniteLengthCategories 3.6 | board | yes: (d) | |
| 3.8 | HyperfiniteLengthCategories 4.9 | board | heading and clause (c) title (constructions of spaces) | |
| 3.8 | HyperfiniteLengthCategories 4.10 | board | yes: every internal type has the law box and is all-legal (a) | |
| 3.8 | HyperfiniteLengthCategories 4.11 | board | clause (a) title | |
| 3.8 | HyperfiniteLengthCategories 4.12 | board | yes: (b), sections (c) | |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.7 | board | yes: (d) | |
| 3.8 | HyperfiniteLengthCategoriesPartIII 1.2 | board | yes: coherence (b); a signature has every G-small index type as an arity (c) | |
| 3.9 | SimultaneousFeasibilityOfPrices §§1.1, 1.4 and 1.6 | head | yes: ent; bundles with x.ctx and x.l; rate and cost of a palette | |
| 3.9 | HyperfiniteLengthCategories 2.5 | board | heading and subject | |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | board | yes: (d) | |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | head | yes | |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes: additive tests, tests bounded by d, the Check on ℤ/3 | |
| 3.10 | HyperfiniteLengthCategories 2.5 | board | heading and subject | |
| 3.10 | HyperfiniteLengthCategoriesPartV 1.4 | board | yes: (c) | |
| 4.11 | HyperfiniteLengthCategories 3.8 | board | yes | |
| 4.11 | HyperfiniteLengthCategories 4.11 | board | heading and subject (closure rules of legality) | |
| 4.11 | HyperfiniteLengthCategoriesPartII 2.7 | board | yes: (b) lifts, (d) small types | |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.4 | board | yes: length categories, axiom (L) | |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.9 | board | yes: subobjects, ⊥ = den, ⊤ = num, dim (b), (c) | |
| 4.11 | HyperfiniteLengthCategoriesPartIII 4.16 | board | yes: joins (d) | |
| 4.12 | HyperfiniteLengthCategories 3.6 | board | yes | |
| 4.12 | HyperfiniteLengthCategories 3.8 | board | yes: a probe is a testable internal type of level 3 | |
| 4.12 | HyperfiniteLengthCategories 4.9 | board | heading and subject | |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.1 | board | yes | |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.2 | board | yes | |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | board | yes | |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | board | yes | |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.4 | board | yes | |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | board | yes: product zones (a) | |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.1 | board | yes | |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.2 | board | yes: nearness (b), and that what holds near ω holds at ω | |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.3 | board | yes: the master oracle (d) | |
| 4.12 | HyperfiniteLengthCategoriesPartV 3.11 | board | yes: boxed families (b) | |
| 4.12 | RestrictionSpacesOfStations 2.8 | board | yes: rolling actions with push and pull (a) | |
| 5.13 | RestrictionSpacesOfStations 5.17 | board | yes: reduction data (a), gauges with δ, lip, ht (b) | |
| 5.13 | SimultaneousFeasibilityOfPrices §1.6 | head | yes: coupons, accept, nonempty rolls | |
| 5.13 | HyperfiniteLengthCategoriesPartII 2.6 | board | yes | |
| 5.13 | HyperfiniteLengthCategoriesPartII 4.12 | board | yes: Σ_s c = res(card s)·c (b); res(|I|ₕ) > 0 (d) | |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.6 | board | yes: dim on zones, legal (e) | |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.7 | board | yes: dim U = 0 iff U = ⊥ (b) | |
| 5.13 | HyperfiniteLengthCategoriesPartV 1.3 | board | yes | |
| 5.14 | RestrictionSpacesOfStations 2.8 | board | yes: ρ_t(x) = x for t ≤ 0; pull(U, t, V) | |
| 5.14 | RestrictionSpacesOfStations 5.17 | board | yes | |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.4 | board | yes | |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.6 | board | yes | |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | board | yes: order of scales (c), moderate elements (d) | |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | board | yes | |
| 5.15 | HyperfiniteLengthCategoriesPartII 4.12 | board | yes | |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.4 | board | yes | |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.6 | board | yes | |
| 5.15 | HyperfiniteLengthCategoriesPartIII 4.15 | board | yes | |
| §0.20 (addition) | DeligneWeightsAndPurity 0.5 | main | yes: (ii), (iii) | the anchor of the link is that of the heading of §0.5 on main |

### Output of the checks

    depcheck: 139 roadmaps, 692 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
    sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Every supplier named is on main (DeligneWeightsAndPurity) or earlier in the merge order than this roadmap.

## Verified sound

- Declarations read: 6 of 6 in `Suggested.lean`; no `set_option`, no `lemma`, no sorry'd data, no `variable`; both imported modules exist at the pin; every Lean name is in the README and every backticked name of the roadmap's own is declared.
- Targets read: all 15 sections (1.1–5.15), the Conventions, the section on the manuscript, the scope and contract sections, and the added unit with its `additions.json` record.
- Headline theorems: levels of cardinality (statable; its level form is stated), existence of price readers, evaluation against good worlds, the register signature (not statable at the pins; each is named in the module docstring with the carriers it lacks, which I confirmed are absent from the pinned libraries). The delivery class is a definition, named in the docstring.
- Library declarations checked at the pins: 20 of Mathlib named for 1.1 and 1.4 (each found in the file the contracts give), the 10 `LinearMap` definitions, 9 of Tau Ceti, and the 9 further Mathlib declarations the added unit names; all exist with the stated hypotheses.
- Locators verified: 21 into OAI26TSF (pp. 130, 131, 271, 273, 277–283, 290–292, each read at the printed page), 1 into ECD (Remark 4.3, printed p. 20), 4 Stacks tags; in OAI26lib the structures and definitions of 12 files (ShelfSpace, GhostSpace, Frame, Reader, Input, Good, Mill, Plant, Chute, Delivery, XTR/Iter, Low/Compiler) compared field by field with 1.1, 1.3, 1.4, 2.5, 2.6, 4.11, 4.12, 5.13, 5.14, 5.15: they agree, C04 aside.
- Checks tested: 51 of the README and 4 of the added unit; one false (R01), none vacuous.
- Sibling citations checked: 90 rows above; none missing, none upward.
- The addition: §0.20 is the next free id of Layer DWP.0 on main (after §0.19; the README of DeligneWeightsAndPurity mentions `0.20` only after the name of another roadmap); its form follows §0.19 (heading, Checks, needs line, sources line); the supplier's `Suggested.lean` carries no signatures for its sections of Layer DWP.0 beyond two definitions, so no declaration is owed; it has no record line, no gap wording and no HTML comment.
- Ownership: no roadmap on main or open states price readers, levels of cardinality, depth completeness or the delivery class (searched by object); the one overlap found is C05.
- Filed text: 17 sections compared (§§1–16 and the preamble); departures: none.

## Not verifiable

- The four parts of HyperfiniteLengthCategories and RestrictionSpacesOfStations were read as the designs on the board; if their packages renumber or restate a clause, the rows above marked "board" need a second look. Rows marked "heading and subject" were not read to the clause.
- OAI26lib: Qualified, Narrow, Countable, Digest, Bounded, Carrier, Ops, Wire, IndexLaw, Ore, Voice, Commands were not compared declaration by declaration; RankCircuits/EC/Extend.lean, Particle/Ready.lean and FQ/Finish.lean were not opened, so the statements that the library has mk_Cp, extend_pair_inj, exists_of_fixed, the proof of ready and the construction of a delivery rest on the README.
- No Lean was run: the proofs sketched in C03 were read off the pinned declarations.

## Source issues

- **Gap** in Stacks at Lemma 27.3 of the chapter Fields (Tag 030M): the source says the purely inseparable subextension is the fixed field of the automorphism group and omits the details; it should be supplied with the argument that this fixed field is purely inseparable; affects nothing.

Source independence: 19 passages compared with 4 sources (OAI26TSF, OAI26lib, ECD, Stacks), none shared beyond standard phrases of at most five words; largest share OAI26lib, 15 of the 15 Locators lines against 17 mentions of OAI26TSF; contents compared with the file list of OAI26lib's folder EllipticRank/FQ: the sections merge and split its files (Frame, Good and Bounded each feed two or three sections; 4.11 and 4.12 come from two other folders) and their order is the one the needs lines force (1.1 → 1.2 → 1.3 → 1.4; 1.3 → 2.5 → 2.6; 2.5 → 3.7 → 3.8; 3.9 → 3.10; 4.11, 4.12 → 5.13 → 5.14 → 5.15): independent.

Research link: The delivery class is the library counterpart of Theorem 10.14 of OpenAI's 2026 preprint on the finiteness of Tate–Shafarevich groups, and is one input of that collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; this rests on the README's Summary and on OAI26TSF §10.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (OpenAI Math Release, repository openai/math, not refereed, verified from the files), which carry every headline. Field: mathematics (cardinal arithmetic, nonstandard analysis, arithmetic). The added cardinal and field statements are textbook facts (Stacks project; Mathlib).

## For the human reviewers

- Licence: the README restates the library's structures field by field and in the library's field order (Mill, Plant, Compiler, Chute; OAI26lib, EllipticRank/FQ and Low). The repository is Apache-2.0 and the files carry no copyright line; whether a notice is owed is yours to read.
- Licence: the summary of Theorem 10.14 in "Relation to the manuscript" lists the theorem's assertions in the theorem's order, in other words (OAI26TSF p. 280, OAI26TSF lines 13949–13962); the source is Apache-2.0.
- Not tested: 12 of the 24 library files the README cites were compared only through their declaration names (listed under "Not verifiable").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2612155f6d7a36491157aa2e48b5895d2f8e9cdb", "job": "RT-GlobalAndLocalRegisters~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
