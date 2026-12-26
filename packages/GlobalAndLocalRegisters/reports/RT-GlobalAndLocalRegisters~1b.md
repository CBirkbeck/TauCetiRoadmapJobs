<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45771#issuecomment-8080329687 -->
Red team round 1 pass b (claude) of 2612155

Verdict: needs_changes

**Source independence:** 11 passages compared with 2 sources (OAI26TSF, ECD), none shared (longest common run 5 words, "additive on short exact sequences", in the restatement of Theorem 10.14); largest share OAI26lib (the Locators line of all 15 sections, against 14 for OAI26TSF), of which only the file FQ/Delivery.lean could be read; contents compared with OAI26TSF §§10.1–10.3: independent (Definition 10.10 ↔ 4.12 and Theorem 10.14 ↔ 5.15 stand out of the manuscript's order, and 1.1–1.4, 2.5–2.6 have no numbered counterpart); the file list of OAI26lib was not compared (see the human reviewers' section).

**Research link:** The delivery class is the formal counterpart of Theorem 10.14 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", used in one step of that collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; rests on the README Summary and OAI26TSF §10.2, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (openai/math, unrefereed, verified from the manuscript's text and the library file read). Field: mathematics (cardinal arithmetic, nonstandard models, lattices of subobjects). The addition to DeligneWeightsAndPurity cites the Stacks project and arXiv:1709.07343v4, both read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "subtotal, computed" of 3.8 says that the rule subtotal_(p+i) = subtotal_p contradicts codiag∘single_0 = id for every register a, and it does not when the signal group of a is zero

   A reader takes the Check as showing that the stated coherence law excludes the wrong rule at every register; at the empty register it excludes nothing. In the Check of 3.8 (line 307), a is "a register"; with the wrong rule, codiag = subtotal_∅ = 0, and codiag∘single_0 = 0. For the empty register (3.7), or any register without slots, Sig(a) is the empty product, the zero group, where id = 0, so 0 = id holds and there is no contradiction. The next Check of the same section already writes "for a nonzero register a". The smallest change: "for a register a with nonzero signal group" in the first sentence of the Check; tested on the empty register (now excluded) and on a register with one slot and modulus 2 (id ≠ 0 on ℤ/2, the contradiction stands).

**Summary.** One finding (P2), a Check that is false at the zero register; four small corrections and two format notes, none blocking. Every statement, route and Check of the README was recomputed on its degenerate cases; every supplier citation was opened; the supplier addition was reviewed as a statement; no departure from the filed text.

Source independence: 11 passages compared with 2 sources (OAI26TSF, ECD), none shared (longest common run 5 words, "additive on short exact sequences", in the restatement of Theorem 10.14); largest share OAI26lib (the Locators line of all 15 sections, against 14 for OAI26TSF), of which only the file FQ/Delivery.lean could be read; contents compared with OAI26TSF §§10.1–10.3: independent (Definition 10.10 ↔ 4.12 and Theorem 10.14 ↔ 5.15 stand out of the manuscript's order, and 1.1–1.4, 2.5–2.6 have no numbered counterpart); the file list of OAI26lib was not compared (see the human reviewers' section).

Research link: The delivery class is the formal counterpart of Theorem 10.14 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", used in one step of that collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; rests on the README Summary and OAI26TSF §10.2, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (openai/math, unrefereed, verified from the manuscript's text and the library file read). Field: mathematics (cardinal arithmetic, nonstandard models, lattices of subobjects). The addition to DeligneWeightsAndPurity cites the Stacks project and arXiv:1709.07343v4, both read.

## C01 — `HasLevel.list` and `HasLevel.set` of `Suggested.lean` follow from one named Mathlib lemma each

`HasLevel.list` is `Cardinal.mk_list_le_max` followed by `max_le` with `Cardinal.aleph0_le_beth` (Mathlib/SetTheory/Cardinal/Aleph.lean) and the hypothesis; `HasLevel.set` is `Cardinal.mk_set`, `Cardinal.beth_succ` and `Cardinal.power_le_power_left`, all three already on the Needs line of 1.1. As acceptance tests they ask an implementer for nothing beyond unfolding `HasLevel`. Delete the two from `Suggested.lean`; README 1.1(b) keeps the statements (its sentence naming the Lean clauses then names `HasLevel.sigma` and `HasLevel.arrow` only). `HasLevel.sigma` and `HasLevel.arrow` need universe lifts and several lemmas, and `hasLevel_padicComplex` needs the cardinality of ℂ_p; they are not one-step.

## C02 — The Needs line of 1.1 cites the new supplier section by its layer and a description, while the route, the Dependencies paragraph and the supplier contracts cite it as DeligneWeightsAndPurity §0.20

In 1.1 (line 72) the item reads "DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities …)"; line 67, line 175 and the contracts (line 680) write §0.20, the id the unit carries in `additions.json`. A reader of the Needs line alone cannot tell which of the twenty sections of that layer is used. It would read "DeligneWeightsAndPurity §0.20" like the other three places.

## C03 — The first half of clause (v) of the added §0.20 generalises a theorem that PerfectoidSpaces §P6.2 owns on main, and the unit does not say so

PerfectoidSpaces §P6.2 (`completion_cardinality_bound`, the paragraph "Completion cardinality") states #Completion(G) ≤ λ^ℵ₀ for a first-countable Hausdorff uniform additive group G with a dense subset of cardinality ≤ λ, by the same sequence argument and with the same source ([ECD] Remark 4.3, p. 20). Clause (v) is strictly more general (a space, no group, no completion), so it is not a restatement, and the README's Scope section records the relation (line 605); the unit in `additions/` does not, so a reader of DeligneWeightsAndPurity sees two roadmaps proving the bound with no pointer between them. One sentence in the unit's route would do ("the case of a completion of a uniform additive group is PerfectoidSpaces §P6.2"); the supplier's list of suppliers then takes PerfectoidSpaces §P6.2 as a comparison entry.

## C04 — The Needs line of 4.12 omits HyperfiniteLengthCategoriesPartIII §2.6, whose order on zones and whose dim the window axiom uses

Clause (window) of 4.12(b) (line 430) uses V ≤ W for zones and dim U(i); HyperfiniteLengthCategoriesPartIII §2.4 has only len and inclusion of elements at ⊤, and the order and "dim U = len U" are its §2.6(a) and (e). The Needs line (line 441) lists §§2.4 and 4.15 of that roadmap only, and the contracts list §2.6 for 4.11 and 5.13–5.15, not 4.12. Add "HyperfiniteLengthCategoriesPartIII 2.6" to the Needs line and the Dependencies paragraph of 4.12, and 4.12 to that contract entry. The edge to that roadmap exists already, so the merge order is unaffected.

## N01 — Sections used by Checks only are marked in the supplier contracts but not on the Needs lines

HyperfiniteLengthCategories §4.13 and HyperfiniteLengthCategoriesPartIII §2.6 (Check of 4.11), HyperfiniteLengthCategoriesPartV §1.4 (Check of 4.12), SimultaneousFeasibilityOfPrices §1.3 (Checks of 1.3 and 5.14), §2.6 of this roadmap (Check of 5.14), RestrictionSpacesOfStations §§5.18 and 5.19 (Checks of 5.13 and 5.14). A clause "(Check only)" on each Needs line would match the contracts.

## N02 — In the first Check of 1.2 (line 115) a probe read is called "qualified"; 1.2(a) uses "admitted" for reads and "qualified" for tests

## Declarations of `Suggested.lean`

No section variables; every binder is in the signature. Compared with the elaborated types the worker recorded.

| declaration | context | README | instances computed | result |
| --- | --- | --- | --- | --- |
| `HasLevel` (def, real body) | α : Type u, n : ℕ | 1.1, with (e) | n = 0: #α ≤ ℶ_0 = ℵ₀, countable; α = ℝ, n = 0: 𝔠 ≤ ℵ₀ false; n = 1: 𝔠 ≤ ℶ_1 = 𝔠 true; α empty: 0 ≤ ℶ_n true | agrees |
| `HasLevel.sigma` | α : Type u, β : α → Type v | 1.1(b) | α empty: 0; α = β a = ℕ, n = 0: ℵ₀·ℵ₀ = ℵ₀; α = ℝ, β = ℝ, n = 1: 𝔠·𝔠 = 𝔠 | true |
| `HasLevel.list` | α : Type u | 1.1(b) | α empty: #List = 1 ≤ ℵ₀; α = Fin 1: ℵ₀ ≤ ℶ_n; α = ℝ, n = 1: max(ℵ₀, 𝔠) = 𝔠 | true; C01 |
| `HasLevel.set` | α : Type u | 1.1(b) | α empty: 1 ≤ ℶ_1; α = ℕ, n = 0: 2^ℵ₀ = ℶ_1; α = ℝ, n = 1: 2^𝔠 = ℶ_2 | true; C01 |
| `HasLevel.arrow` | α : Type u, β : Type v | 1.1(b) | α empty: 1; β empty, α nonempty: 0; α = β = ℕ, n = 0: ℵ₀^ℵ₀ = 𝔠 = ℶ_1; α = β = ℝ, n = 1: 𝔠^𝔠 = 2^𝔠 = ℶ_2 | true |
| `hasLevel_padicComplex` | p : ℕ, [Fact p.Prime], 1 ≤ n | 1.1(c) | #ℂ_p = 𝔠 = ℶ_1 ≤ ℶ_n for n ≥ 1; n = 0 excluded by hn (𝔠 ≤ ℵ₀ false); p = 2 no exception | true |

Headline theorems of the README: levels of cardinality (1.1), existence of price readers (1.4), evaluation against good worlds (2.6), the register signature (3.8). The first is stated; the module docstring names the other three, the alphabets and A_inf as not statable, each with the missing carriers, which I confirmed absent from the pinned Mathlib and Tau Ceti by name. No stand-in, no sorry'd data, no `set_option`, `theorem` throughout, imports of two Mathlib modules.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b), (d), (e) | κ = ℵ₀, 𝔠; α empty; lists of Fin 1; Set ℝ; ℕ → ℝ | κ + κ = κ·κ = κ; #List(Fin 1) = ℵ₀; 2^𝔠 > 𝔠; 𝔠^ℵ₀ = 𝔠; #Alphabet_1 = 2^ℵ₀ = ℶ_1 | true | none |
| 1.1(c), (f) | A_inf ⊆ (ℤ → ℂ_p) | 𝔠^ℵ₀ = 𝔠 = ℶ_1 (f); arrow rule gives ℶ_2 (c) | true | none |
| 1.2(b), (d) levels | Ω finite, Key of level 6 | lines: ℝ × (finite ⊕ Σ_Key (level 6)^finite): level ≤ 6 ≤ 7; codes: level ≤ 7 | true | none |
| 1.2(c) | parity map on {0,1,2}; probe read with admitted label | fibres {0,2}, {1}: same partition; the same read | true | none |
| 1.2(e) and its Check | table 0 on rendered queries, 1 elsewhere | p(q) = 1, p(render c) = 0; second clause of Invariant fails | true | none |
| 1.3(b) | empty query; token of volume 0 | d = 0: the absolute value of quote is ≤ 0; 0 ≤ spend ≤ Γ³·0 | true | none |
| 1.4 levels and main route | aux of level 6; n = 29; two tickets with one screen; card w > M | 7, 8, 9 ≤ 32; 29 + 3 = 32; post(pre(post t)) = post t only is used; contract at ∅ | true | none |
| 2.5(a)–(d) | A = 1; J finite | J ≼ 1 ≤ A contradicts A ≺ J; J > 1 gives l ≤ l³² ≤ L; Γ > 1 gives Γ ≤ Γ⁶⁴ ≤ M | true | none |
| 2.6(b)–(e) | no w with Done; fullness False at blank; Γ only > 1 | hypothesis vacuous, eval f ≤ eval f − 1/M false; 1 ≤ₐ 0 false; 1/M standard | true; fullness needed | none |
| 3.7(a)–(c) | I empty; I = ℕˢ; shape of volume Γ | volume 0; pi₀ = empty shape; not active | true | none |
| 3.8 coherence | I = [2], p = {0}; ℕˢ; a = empty register | x₀ + x₁ = x₁ + x₀; eval₀∘diag = 0 ≠ id; id = 0 on the zero group | Check false at the zero register | R01 |
| 3.9 statement | x fine, y not | count(prod) − count(x) = count(y) not moderate | true | none |
| 3.10(i)–(iii) | ℤ/2 named by ℤ; wait(t, −1); indicator of 0 on ℤ/3; empty and full mask | code(1+1) = 0 ≠ 2; depth 1 > 0; f(1−1) = 1, f(1−2) = 0 with f(1) = f(2) = 0; zero command and ex(0, cast) | true | none |
| 4.11 | D = 0; c true, c false; c = "p is standard"; ⊤ = ⊥ | recursion void; selector gives f, g; dim jumps from dim V > 0 to 0, against overspill; Sub V a point | true | none |
| 4.12 Checks | Readout(0, W); hot budget; ⊥ | r = 0 gives W(i, 0), and conversely at the master oracle; Fast(0) then (mono); (bot) with (sparse) | true | none |
| 5.13 Checks | constant on Ω; empty register; U = ⊥ | (res of the internal cardinality)·c divided by itself = c, the divisor > 0; dim ≤ 0 gives ⊥; val(−2·lip·ask) ≤ₐ S | true | none |
| 5.14 Checks | t = u = 0; d = 0; stereo(0, 0) | meter = 0 at good worlds (zero law, contexts of ≤ M ≤ M⁵ seed slots); pull(U, 0, V) = U ⊓ V; product law of reductions | consistent | none |
| 5.15 statement and Checks | G′ = G; G′ < G with a colour of moderate mass m; all positive masses not moderate | identity chute; N·m ∈ [v(G), v(G) + m) moderate at G, not at G′; all registers of volume 0 | true | none |
| §0.20(v) | D empty; ℝ ⊇ ℚ; indiscrete space | 0 ≤ 0; 𝔠 = ℵ₀^ℵ₀; fails without Hausdorff | true | C03 |
| §0.20(vi) | ℚ̄ and the closure of ℚ(x); K countable; K uncountable with κ > #K | degrees 0 ≠ 1; #s = κ from κ = max(#K, #s, ℵ₀) | true | none |
| §0.20(vii) | characteristic 0 (q = 1); k = 𝔽_p(t); z transcendental | z ∈ k; t^(1/p) fixed, not in k; z ↦ z + 1 | true | none |

## Supplier citations

"Board design" means the supplier's accepted design text on the board (it is earlier in the merge order and has no folder on main or in an open pull request); "open head" the head of its open pull request; "main" the roadmap repository's main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 1.1 | board design, §1.1(a) | yes | Alphabet_0 = ℕ, Alphabet_(n+1) the power set |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | open head | yes | W(A) a set of maps ℤ → A, ghost_j(x) = x(j), A_inf = W(ℂ_p) |
| 1.1 | DeligneWeightsAndPurity §0.5 | main | yes | clause (iii), on which §0.20 rests; no route of 1.1 uses it directly |
| 1.1 | DeligneWeightsAndPurity Layer DWP.0 (the added §0.20) | the unit of this package; id 0.20 free on main after `### 0.19.` | yes, clause (v) | C02 |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | open head | yes | ports, exact and probe reads, tests, pull-back, retiming, shift, Can, ≤ |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | clause (o): ex(d, f) ≤ T iff T determines f at depth d; sum rule |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | slot lists, contexts, clocks with finitely many places, queries, tables without laws |
| 1.2 | SimultaneousFeasibilityOfPrices §1.3 | open head | yes | reindexings (a), the two clauses of Invariant (b) |
| 1.3 | SimultaneousFeasibilityOfPrices §1.2 | open head | yes | token catalog and offer (c) |
| 1.3 | SimultaneousFeasibilityOfPrices §1.5 | open head | yes | J, l, G, M, B, L |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | open head | yes | palettes (c) |
| 1.3 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes | Blanket bound d·M²⁰ (b), Cap bound G³·vol (f), joints (g), tickets and Holds (h) |
| 1.3 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | tickets in Alphabet_32, worlds, readers |
| 1.4 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | codes of shapes, finite colours, finite alphabets of slots |
| 1.4 | SimultaneousFeasibilityOfPrices §1.2 | open head | yes | tokens as trees: seeds and the two children of a fork |
| 1.4 | SimultaneousFeasibilityOfPrices §1.4 | open head | yes | prices from a table are values at exact tests (c) |
| 1.4 | SimultaneousFeasibilityOfPrices §1.6 | open head | yes | ask of a coupon (b) |
| 1.4 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes | menus of at most M tokens; contract for sets of at most M tickets, also ∅ |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | oracle tickets are elements of Alphabet_32 |
| 2.5 | SimultaneousFeasibilityOfPrices §1.5 | open head | yes | J ≤ l, l³² ≤ L, G⁶⁴ ≤ M, 1 ≤ B ≤ l, disc = 1/l |
| 2.5 | SimultaneousFeasibilityOfPrices §1.6 | open head | yes | roll with finite nonempty sample space (a) |
| 2.5 | HyperfiniteLengthCategories 2.4 | board design | yes | standard internal type αˢ (c) |
| 2.5 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 2.5 | HyperfiniteLengthCategories 3.8 | board design | yes | testable types (b) |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, ≺ and their laws (b) |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales (b), moderate (d) |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | light sets (a) |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | width (c) |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | ready (d) |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes | Holds at menu(∅) is Prices at ∅ |
| 2.6 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≤ₐ a preorder compatible with sums |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | tiny: below v(G)^(−n) for every standard n |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | parameter triples (c), internal singletons fit (d) |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | observers with a fullness for (ν, ρ, γ); the Check with fullness False |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | constants and linearity (b), bounded readers (c), monotonicity along Good(t, w) when the fullness holds and t fits (d) |
| 3.7 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | vol additive on products and indexed products |
| 3.7 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 3.7 | HyperfiniteLengthCategories 3.6 | board design | yes | internal finiteness (c) |
| 3.7 | HyperfiniteLengthCategories 4.11 | board design | yes | closure rules |
| 3.7 | HyperfiniteLengthCategories 4.12 | board design | yes | packing (a), packs of plots (b) |
| 3.7 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate closed under sums, tiny are moderate (d) |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | val has moderate values (a) |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types are internally finite and testable (d) |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.10 | board design | yes | hsum |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | hsum =ₐ val of the residue sum (b) |
| 3.8 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 3.8 | HyperfiniteLengthCategories 3.6 | board design | yes | Dyn and box (d) |
| 3.8 | HyperfiniteLengthCategories 4.9 | board design | yes | law of a subtype (c) |
| 3.8 | HyperfiniteLengthCategories 4.10 | board design | yes | internal types carry the law box and are all-legal (a) |
| 3.8 | HyperfiniteLengthCategories 4.11 | board design | yes | the quotation preserves plots (a) |
| 3.8 | HyperfiniteLengthCategories 4.12 | board design | yes | packs of plots (b), sections (c) |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small implies testable (d) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | knobs (a), the seven and the eight identities of coherence (b), signature at G (c); the README's eight identities are those of (b), in its order |
| 3.9 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | ent_p(c, f) = p(c, none, 0, ex(1, f)) (d) |
| 3.9 | SimultaneousFeasibilityOfPrices §1.4 | open head | yes | bundles with x.ctx, x.l, products (b) |
| 3.9 | SimultaneousFeasibilityOfPrices §1.6 | open head | yes | rate and cost of a palette (c) |
| 3.9 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate closed under sums and differences |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | open head | yes | pull-backs preserve ≤ |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | bounded by d, shifted, additive; closure of additive tests; the Check on ℤ/3 |
| 3.10 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 3.10 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | bounded readers (c) |
| 4.11 | HyperfiniteLengthCategories 3.8 | board design | yes | testable |
| 4.11 | HyperfiniteLengthCategories 4.11 | board design | yes | closure rules |
| 4.11 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types (d); lifts (b) in the Check |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | length categories at G |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, Sub V a bounded lattice (b), dim (c) |
| 4.11 | HyperfiniteLengthCategoriesPartIII 4.16 | board design | yes | joins over small types (d) |
| 4.12 | HyperfiniteLengthCategories 3.6 | board design | yes | internal maps and predicates, box |
| 4.12 | HyperfiniteLengthCategories 3.8 | board design | yes | probes have level 3 (b) |
| 4.12 | HyperfiniteLengthCategories 4.9 | board design | yes | legal families |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, =ₐ |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, moderate |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res, val |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types, legal residue families |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | image, ker, ×, ⊥ of zones; axiom (L); the order and dim of the window axiom are §2.6: C04 |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | product zones (a) |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | internal readers (b) |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | "near ω" (b) |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | the master oracle (d) |
| 4.12 | HyperfiniteLengthCategoriesPartV 3.11 | board design | section found, names boxed families | clause (b) not read in full |
| 4.12 | RestrictionSpacesOfStations 2.8 | board design | yes | rolling actions with push and pull (a) |
| 5.13 | RestrictionSpacesOfStations 5.17 | board design | yes | gauges for labels light at G: δ, lip, ht, grading with rebate (b) |
| 5.13 | SimultaneousFeasibilityOfPrices §1.6 | open head | yes | coupons and accept (b), (c); the README's coupon has one dst for all ω, a special case |
| 5.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | res, val |
| 5.13 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | residue sums (b); positivity of the residue of the internal cardinality of a nonempty small Ω (d) |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | lattice of zones, dim |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | dim U = 0 iff U = ⊥ (b) |
| 5.13 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | the master oracle |
| 5.14 | RestrictionSpacesOfStations 2.8 | board design | yes | pull(U, t, V), ρ_t = id for t ≤ 0 |
| 5.14 | RestrictionSpacesOfStations 5.17 | board design | yes | red_p |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | ker, × of zones |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | ≤, ⊓, ⊔ |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | order of scales (c); moderate at G gives moderate at G′ ≥ G (d) |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types |
| 5.15 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | small at G gives small at G′ ≥ G (a) |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | zones, image, ker |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | ⊔, ⊓, ⊥ |
| 5.15 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | product zones |
| §0.20 (addition) | DeligneWeightsAndPurity 0.5 | main | yes | (ii) is the case K a countable field, M = ℂ, κ = 𝔠 of (vi); (iii) gives #ℚ̄_p = 𝔠 |

## Verified sound

- Declarations read: 6 of 6 (table above). Bold targets and lettered clauses read: all of 1.1–5.15, the Conventions, the comparison section, the consumers, scope and contracts (688 lines).
- Checks tested: 51 of 51 in the README and 4 of 4 in the added unit; one false at a degenerate case (R01), none vacuous.
- Locators verified in OAI26TSF: 24 (§7.3.3 p. 131; Definition 7.5 p. 130; §10.1.1 p. 271; Definition 10.4 and the table hypothesis p. 273; §10.2.1 and Definition 10.8 p. 277; Definitions 10.9–10.12 p. 278; Definition 10.13 and the two height inequalities p. 279; §10.2.2 p. 279; Theorem 10.14 and the three paragraphs after it p. 280; five levels and the acyclic diagram p. 281; Definition 10.15 p. 281; 10.19 p. 282; 10.20 p. 283; §10.3 pp. 290–292 with the scales e_50, e_17, e_13, e_9). In ECD: Remark 4.3, p. 20. In Stacks: Tags 09GU, 09GV, 030F, 030M. In OAI26lib: `Yield` and `Delivery` in FQ/Delivery.lean (the chute goes from the mill of the high input to the mill of z, as 5.15(d) says).
- Library names verified at the pins: the 32 Mathlib declarations of the Needs lines of 1.1, 1.4 and 3.8, with the files the contracts give (including `Function.graph_injective` in Mathlib/Basic/Rel.lean); 9 Mathlib and 8 Tau Ceti declarations of the added unit, with their hypotheses (`TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` is over a perfect field, `exists_ringEquiv_extend` for a countable ring, as the README says).
- Sibling citations checked: 101 rows above, against 10 roadmaps; the README's translation table of the family's numbering agrees with the headings of each. Comparisons: PerfectoidSpaces §P6.2 and BelyiMaps §10.5 on main say what the Scope section says. Every named consumer and planned owner (the four later parts, SimultaneousNearMinimizers, InterpolationAtRetainedPlaces, VerticalFluxReduction, ExtractionOfGaussianFlags, RestrictionToSynchronizedIntervals, EllipticCurveEnvironments, LocalDifferentsThroughEmbeddings) has a folder on the board; TateShafarevichFiniteness is on main.
- The addition: placed after `### 0.19.` at the end of Layer DWP.0 in the form of that unit; id 0.20 occurs in the supplier only after another roadmap's name; no gap wording, no record line; its three clauses are not stated by Mathlib or Tau Ceti as single declarations (the cardinality of ℂ_p follows from `PadicComplex.separableSpace`, `TauCeti.mk_le_continuum_of_secondCountableTopology` and `continuum_le_cardinal_of_nontriviallyNormedField`, as the README's Scope section says).
- Ownership: no roadmap on main or open declares a level-of-cardinality predicate or any object of 1.2–5.15; no shared fully qualified Lean name.
- Policy: the pull request changes only the package folder; no process words, pull-request numbers, machine paths, `lemma` or `set_option`.
- Dependency check: `depcheck: 139 roadmaps, 692 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` against main.
- Filed text: 16 sections and the preamble compared; departures: none.

## Not verifiable

- OAI26lib beyond FQ/Delivery.lean: the 23 other files and the roughly 330 declaration names of the Locators lines are not in the texts held here, so the statuses T1 ("a declaration with a closed term at its locator") rest on the filed text.
- The five suppliers read as board designs (HyperfiniteLengthCategories, its Parts II, III and V, RestrictionSpacesOfStations) may change ids when packaged; the citations hold for the designs as they stand.
- BooleanCircuitsAndBitArithmetic §§1.2, 1.3 and 3.4 (compared only in 4.11): the selector of its Conventions matches; the three sections were located by heading, not read through.
- No Lean was run in this pass; types were compared with the elaborated signatures recorded for this head.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries the most locators; only FQ/Delivery.lean was readable. Sections 1.1–5.15 correspond one to one to its files as the Locators lines list them (ShelfSpace … Delivery); the filed text of board issue 41566 fixes that sectioning.
- **Licence.** OAI26TSF and OAI26lib are Apache-2.0 files of the repository openai/math at commit 25d68c0, machine-written and unrefereed (sources manifest); the README restates definitions of the library field by field under other names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2612155f6d7a36491157aa2e48b5895d2f8e9cdb", "job": "RT-GlobalAndLocalRegisters~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
