<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45771#issuecomment-8082541136 -->
Red team round 2 pass b (claude) of 6aa3ff5

Verdict: accepted

**Source independence:** 18 passages compared with 4 sources (OAI26TSF 9, OAI26lib 6, Stacks 2, ECD 1), none shared (longest common run 5 words, "additive on short exact sequences", in the account of Theorem 10.14); largest share OAI26lib, the Locators line of all 15 sections against 14 for OAI26TSF; contents compared with the file list of OAI26lib's folder EllipticRank/FQ and with OAI26TSF §§10.1–10.3: independent (the sections merge and split the library's files, 4.11 and 4.12 come from two other folders, and the order is the one the needs lines force: 1.1 → 1.2 → 1.3 → 1.4, 1.3 → 2.5 → 2.6, 2.5 → 3.7 → 3.8, 3.7 → 3.9 → 3.10, 4.11 and 4.12 → 5.13 → 5.14 → 5.15).

**Research link:** The delivery class is the formal counterpart of Theorem 10.14 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", and one input of that collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; rests on the README's Summary and on OAI26TSF §10.2, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (repository openai/math, unrefereed, verified from the manuscript and 21 library files read). Field: mathematics (cardinal arithmetic, nonstandard models, lattices of subobjects). The added unit cites the Stacks project and arXiv:1709.07343v4, both read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and three format notes, none blocking. Every finding and remark of round 1 is repaired at this head, and no repair introduced an error. The full pass was run again: every statement, route and Check was recomputed on its degenerate cases, every supplier section was reopened, 21 files of the formal library were opened and compared with the README, and the added unit was reviewed as a statement. There is no departure from the filed text.

Source independence: 18 passages compared with 4 sources (OAI26TSF 9, OAI26lib 6, Stacks 2, ECD 1), none shared (longest common run 5 words, "additive on short exact sequences", in the account of Theorem 10.14); largest share OAI26lib, the Locators line of all 15 sections against 14 for OAI26TSF; contents compared with the file list of OAI26lib's folder EllipticRank/FQ and with OAI26TSF §§10.1–10.3: independent (the sections merge and split the library's files, 4.11 and 4.12 come from two other folders, and the order is the one the needs lines force: 1.1 → 1.2 → 1.3 → 1.4, 1.3 → 2.5 → 2.6, 2.5 → 3.7 → 3.8, 3.7 → 3.9 → 3.10, 4.11 and 4.12 → 5.13 → 5.14 → 5.15).

Research link: The delivery class is the formal counterpart of Theorem 10.14 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", and one input of that collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; rests on the README's Summary and on OAI26TSF §10.2, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (repository openai/math, unrefereed, verified from the manuscript and 21 library files read). Field: mathematics (cardinal arithmetic, nonstandard models, lattices of subobjects). The added unit cites the Stacks project and arXiv:1709.07343v4, both read.

## Round 1, finding by finding

Ids are those of the round-1 reports: pass a (F01, C01–C06, N01, N02) and pass b (F01, C01–C04, N01, N02).

- **Pass a, F01 (the Check "1/M is tiny" of 2.6): repaired.** The Check now reads "That 1/M is infinitesimal needs no field of this kind: M ≥ Γ ≥ L ≥ l ≥ J … and J is infinite (2.5). What 1 ≺_v(G) Γ adds is tininess at G." Recomputed: SimultaneousFeasibilityOfPrices §1.5(a) has J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M, so M ≥ J; 1 ≺ J says J > 2^n for every standard n (HyperfiniteLengthCategoriesPartII §1.1(a): x ≺_g y when y ≼_g x fails), so 1/M < 1/n. At G = of(M), M ≤ v(G)^k for some k, so 1/M ≥ v(G)^(−k) is not tiny, and L ≤ M is moderate there. The new text is true.
- **Pass b, F01 (the Check "subtotal, computed" of 3.8): repaired.** It now reads "a register a with at least one slot, so that its signal group Sig(a) is nonzero (the modulus of the grid is > 1)" and adds "At a register without slots, such as the empty register, Sig(a) = 0, every arrow into it is 0, and the two rules cannot be told apart." Recomputed with one slot and modulus 2: codiag∘single_0(1) = 1 ≠ 0. The next Check reads "a register a with Sig(a) ≠ 0".
- **Pass a, C01: repaired.** "its clause (d) needs Mathlib only, and its clause (e) needs Mathlib and the alphabets."
- **Pass a, C02 and pass b, C02 (the needs line of 1.1 cites the added section by its layer): applied differently, and the reason holds.** The item now ends "which this roadmap adds". I ran the section check on a copy of the README with the item rewritten as the id: it reports one finding, because the supplier on main ends at §0.19 until the unit is applied. The route of 1.1(c), the Dependencies paragraph and the contracts cite §0.20, the id the unit carries.
- **Pass a, C03 and pass b, C01 (padding): repaired.** `Suggested.lean` keeps `HasLevel`, `HasLevel.sigma` and `HasLevel.arrow`; 1.1(b) reads "The clauses for dependent sums and function types are `HasLevel.sigma` and `HasLevel.arrow`", and the module docstring says which clauses follow in one step.
- **Pass a, C04: repaired.** 4.12(b) reads "legal wires a, b and legal arrows f over P". The library's field `imageKer` (OAI26lib, EllipticRank/Low/Compiler.lean, structure `Compiler`) takes `Legal a`, `Legal b` and `Legal f`.
- **Pass a, C05 and pass b, C03: repaired.** The unit's route of (v) ends "Applied to the completion of a first-countable Hausdorff uniform additive group, in which the image of a dense subset of the group is dense, (v) gives the bound of PerfectoidSpaces §P6.2 (completion cardinality)." The completion of such a group is Hausdorff and first countable, so (v) applies; PerfectoidSpaces on main states that bound under `IsUniformAddGroup`, `T2Space` and `FirstCountableTopology`.
- **Pass a, C06: repaired.** Clause (vi) reads "this equivalence is cited, from Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` and Mathlib `AlgEquiv.lift_trdeg_eq`. Prove that the two degrees are equal, both being `κ`, when `#L = #M = κ > max(#K, ℵ₀)`". Both declarations exist at the pins.
- **Pass b, C04: repaired.** The needs line and the Dependencies sentence of 4.12 list HyperfiniteLengthCategoriesPartIII 2.6, and the contract entry for §§2.6, 2.7, 3.9 lists 4.12.
- **Pass a, N01 and pass b, N01: repaired.** The needs lines of 1.3, 2.6, 4.11, 4.12, 5.13, 5.14 and 5.15 carry their Check-only items ("for the first Check only" and the like); each was matched to the Check that uses it.
- **Pass a, N02: repaired.** The reference reads "030M (a normal algebraic extension is Galois over a purely inseparable subextension, which its proof takes to be the fixed field of the automorphism group)", which is Lemma 27.3 of the chapter and the first step of its proof (Stacks line 1758).
- **Pass b, N02: repaired.** "a probe read is admitted for book exactly when book holds of its label."

## C01 — The Summary's headline on levels is the form for every infinite cardinal κ, and the Lean file states its instance at ℶ_n without saying so

The Summary's first headline (line 7) is 1.1(d): closure of the types of size at most κ for every infinite κ. `Suggested.lean` states the two clauses on dependent sums and function types at κ = ℶ_n only (`HasLevel.sigma`, `HasLevel.arrow`), their docstrings point to 1.1(b), and the module docstring lists what is not statable but is silent on 1.1(d), which needs nothing beyond `Mathlib.SetTheory.Cardinal.Aleph`. A reader who checks the file against the Summary finds the headline at a smaller generality than announced. Either would do: state the two theorems for a cardinal κ with ℵ₀ ≤ κ (the level forms are then their instances), or add a sentence to the module docstring that 1.1(d) is a README target and that the file states its instances at ℶ_n, the form the later layers use. No stated result changes.

## C02 — The Check "The empty family of inputs" of 5.15 speaks of "the inputs that exist", and this roadmap does not show that an input exists

The Check (line 562) says rightly that with no inputs the empty family would be a delivery, and then that "the class has content through the inputs that exist". An input needs a proof of ready, an internal frame (so a price reader, which 1.4 gives only under the inventory contract) and a scale with the size fields of 2.5; no section here constructs one, and I found none in the cited sections I opened. A reader takes the last clause as a statement that inputs exist. Name the roadmap that constructs an input, or word the clause conditionally ("the class has content only where inputs exist; this roadmap constructs none").

## N01 — The needs line of 5.13 omits HyperfiniteLengthCategoriesPartIII 2.4, whose image and product of zones 5.13(v) and the definition of ask use; the contract entry for §2.4 lists 4.11, 4.12, 5.14 and 5.15 only. The edge to that roadmap exists, so the order is unaffected.

## N02 — The third Check of 3.7 (line 285) says "a nonempty register", a term the README does not define; the parallel "nonzero register" of 3.8 became "a register a with Sig(a) ≠ 0" in the last repair. The sentence is true of every register, so "a register" would do.

## N03 — The manifest's note on OAI26lib says "the 25 further files of the locator"; the locator names 26 files besides FQ/Delivery.lean (23 restated and 3 located).

## Declarations of `Suggested.lean`

The file has no `variable` or `include`; every binder is in the declaration's own signature. I compared the recorded elaborated types with README 1.1; they agree. No Lean was run.

| declaration | context | README | values computed | result |
| --- | --- | --- | --- | --- |
| `HasLevel` (def, real body) | `α : Type u`, `n : ℕ`; `#α ≤ ℶ_n` in universe u | 1.1 with (e) | n = 0: ℶ_0 = ℵ₀, countability; ℝ at n = 0: 𝔠 ≤ ℵ₀ false; ℝ at n = 1: 𝔠 ≤ ℶ_1 = 𝔠 true; empty α: 0 ≤ ℶ_n | agrees; the library's `Space n α` is `#α ≤ #(Alphabet n)` for `α : Type` |
| `HasLevel.sigma` | `α : Type u`, `β : α → Type v`, conclusion in `max u v` | 1.1(b) | α empty: 0; α = β a = ℕ, n = 0: ℵ₀·ℵ₀ = ℵ₀; α = ℝ with fibres ℝ, n = 1: 𝔠·𝔠 = 𝔠; fibres empty: 0 | true; C01 |
| `HasLevel.arrow` | `α : Type u`, `β : Type v` | 1.1(b) | α empty: 1 ≤ ℶ_(n+1); β empty, α nonempty: 0; α = β = ℕ, n = 0: ℵ₀^ℵ₀ = 𝔠 = ℶ_1; α = β = ℝ, n = 1: 𝔠^𝔠 = 2^𝔠 = ℶ_2 | true; C01 |

Headline theorems of the README: levels of cardinality (1.1), existence of price readers (1.4), evaluation against good worlds (2.6), the register signature (3.8). The first is stated in its level form (C01). The docstring names the other three, the alphabets and A_inf as not statable with the carriers each lacks; palettes, the inventory contract, observers, scales, knobs and the alphabets are absent from the pinned Mathlib and Tau Ceti (searched by object). No stand-in, no sorry'd data, no `set_option`, `theorem` throughout, one Mathlib import.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b), (d), (e) | κ = ℵ₀, 𝔠; α empty; List (Fin 1); Set ℝ; ℕ → ℝ; n = 0, 1 | κ + κ = κ·κ = κ; #List (Fin 1) = ℵ₀; 2^𝔠 > 𝔠; 𝔠^ℵ₀ = 𝔠; #Alphabet_0 = ℵ₀ = ℶ_0, #Alphabet_1 = 2^ℵ₀ = ℶ_1 | true | none |
| 1.1(c), (f) | A_inf inside ℤ → ℂ_p | (c): ℤ and ℂ_p of level 1 give level 2; (f): 𝔠^ℵ₀ = 𝔠 = ℶ_1 | true, (f) sharper | none |
| 1.2(b), (d) levels | Ω finite, Key of level 6, W of level 6 | lines: ℝ × (finite ⊕ Σ over Key of maps into a group of level 6), level ≤ 7; codes: Σ over n, Fin n → W, modes, starts, lists of lines, level ≤ 7; the library's `space_line` and `Spines.space` give the same counts | true | none |
| 1.2(c) | parity on {0, 1, 2}; a probe read with admitted label | fibres {0, 2} and {1}, the same partition as f; the same read | true | none |
| 1.2(e), its Check | the table 0 on rendered queries and 1 elsewhere; a context over an index type other than Fin n | p(q) = 1 and p(render c) = 0 for a reindexing of q, against the second clause of Invariant | true | none |
| 1.3(b) | empty query; token of volume 0; a query with starts 0 and reads of depth ≤ 0 | Clamp(·, 0) holds, so the absolute value of cost is ≤ 0·M^20 = 0; 0 ≤ spend ≤ Γ^3·0 | true | none |
| 1.4 | auxiliaries of level 6 and of level 29; two tickets with one screen; a world of more than M tickets | 7, 8, 9 ≤ 32 and 30, 31, 32; only post(pre(post t)) = post t is used, and pre(post t) need not be requested since the contract's state wins every ticket of the set; contract at ∅ | true | none |
| 2.5(a)–(d) | A = 1; J finite; G = ⊥ | J ≼ 1 ≤ A against A ≺ J; l ≤ l^32 needs l ≥ 1, from l ≥ J > 1; Γ ≤ Γ^64 needs Γ ≥ 1, from 1 ≺_v(G) Γ; at ⊥ moderate means finite, against L ≥ J | true | none |
| 2.6(a)–(e) | no w with Done; fullness False at the empty world; G = of(M); a triple with ν ≤ M | ω.eval f ≤ ω.eval f − 1/M false for M > 0; the reader 0 on Done and 1 elsewhere gives 1 ≤ₐ 0; 1/M ≥ v(G)^(−k) not tiny; card w ≤ ν ≤ M. The supplier's monotonicity is exact and at a fixed triple, and boundedness of readers does not depend on the triple | true | none |
| 3.7(a)–(c) | I empty; I = ℕˢ; internal family with moderate values on a small I | volume 0; pi₀ is the empty shape; the internal set of n with every vol(w(i)) ≤ v(G)^n contains every infinite n, hence a standard one, and the cardinality is moderate, so the sum is moderate | true | N02 |
| 3.8 | I = [2], p = {0}; ℕˢ; Sig(a) = ℤ/2 and Sig(a) = 0 | x_0 + x_1 = x_1 + x_0; eval_0∘diag = 0 ≠ id on ℤ/2 and = id on 0; the eight identities are those of HyperfiniteLengthCategoriesPartIII §1.2(b), in its order | true | none |
| 3.9 | x fine, y not; nil; one key | count(prod) − count(x) = count(y) not moderate; 0, 0, 0; the rate of the key slot | true | none |
| 3.10(i)–(iii) | Label = ℤ/2 named by ℤ; wait(ex(0, id), −1); the indicator of 0 on ℤ/3; empty and full masks | code(1 + 1) = 0 ≠ 2; depth 1 > 0; f(1) = f(2) = 0 with f(1 − 1) = 1 and f(1 − 2) = 0; the zero command and ex(0, cast) | true | none |
| 4.11 | D = 0; c true everywhere, false everywhere; c = "p is standard"; ⊤ = ⊥ | no t < 0; (f ⊓ ⊤) ⊔ (g ⊓ ⊥) = f and (f ⊓ ⊥) ⊔ (g ⊓ ⊤) = g; the internal set where a lift exceeds val(dim V)/2 would be the standard numbers below the horizon, against overspill; Sub V a point | true | none |
| 4.12 | Readout of the zero family; hot budgets; ⊥ over a probe | r = 0 gives W(i, 0), and conversely at the master oracle res of an element =ₐ 0 is 0; Fast(d) gives Fast(0) gives Fast(e) for e ≥ 0; (bot) with (sparse). Compared with the library's `Readout`, `Compiler`, `Catalog`, `Cold`, `Hot`, `Pairing`, field by field | true; (bot) is over a probe in the library, as the README has it | none |
| 5.13 | constant on a nonempty small Ω; the empty register; U = ⊥ | res of the internal cardinality times c, divided by itself, is c, the divisor > 0; dim U ≤ res 0 = 0 gives U = ⊥; val(−2·lip·ask) ≤ₐ S | true | N01 |
| 5.14 | t = u = 0; d = 0; stereo(0, 0); t = tap(r, id) | meter(p, x, 0) = 0 at every world already by Blanket with Clamp(·, 0), so (iv) reads 0 =ₐ 0; pull(U, 0, V) = U ⊓ V as ρ_0 = id; the product law of reductions; at the identity tap, mute = ⊥ and dim red_p(zone x) = D·dim zone(x), the price of the identity read at depth D with weights summing to 1 | consistent | none |
| 5.15 | G′ = G; G′ < G with a colour of moderate positive mass m; every positive mass not moderate | the identity is a chute; N = ⌈v(G)/m⌉ gives v(G) ≤ N·m < v(G) + m, moderate at G and not at G′; every register of volume 0. The library's `Chute` compares dim and ht at the value of the lower scale, as (c) says | true | C02 |
| §0.20(v) (the unit) | D empty; ℝ with ℚ; an indiscrete space with more than 𝔠 points; a completion | 0 ≤ 0; 𝔠 = ℵ₀^ℵ₀; a point is dense and 1^ℵ₀ = 1; the completion of a first-countable Hausdorff group is first countable and Hausdorff | true; Hausdorff needed | none |
| §0.20(vi) (the unit) | closures of ℚ and of ℚ(x); K countable; K uncountable with κ > #K | degrees 0 ≠ 1, κ = ℵ₀ not above max(#K, ℵ₀); #s = κ from κ = max(#K, #s, ℵ₀) with s nonempty | true | none |
| §0.20(vii) (the unit) | characteristic 0 (q = 1); k = 𝔽_p(t); z transcendental; k perfect | the fixed field is k; t^(1/p) is fixed and not in k; z ↦ z + 1 moves z; z^q = b^q gives z = b | true | none |

## Supplier citations

"Board design" is the supplier's accepted design on the board (the four parts of HyperfiniteLengthCategories and RestrictionSpacesOfStations, which are earlier in the merge order and are neither on main nor in an open pull request); "open head" is the head of the open pull request that adds the roadmap; "main" is the roadmap repository's main. Every row was reopened in this round.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 1.1 | board design | yes | (a): Alphabet_0 = ℕ, Alphabet_(n+1) the subsets of Alphabet_n |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | open head | yes | A_inf = W(ℂ_p), a set of maps ℤ → ℂ_p with ghost_j(x) = x(j) |
| 1.1 | DeligneWeightsAndPurity §0.5 | main | yes | (iii): the cardinality 𝔠 of ℚ_ℓ and of its algebraic closure, on which the added section rests |
| 1.1 | DeligneWeightsAndPurity Layer DWP.0 (the section this package adds) | the unit of this package; its id 0.20 is free on main, where the layer ends at 0.19 | yes | clause (v), the cardinality 𝔠 of ℂ_p |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | open head | yes | ports, reads, tests, determination, Can, ≤; T ≤ T, S ≤ S + T, pull-backs keep ≤ |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | tests bounded by d, shifted, additive; clause (o); the Check on ℤ/3 |
| 1.2 | SimultaneousFeasibilityOfPrices §§1.1 and 1.3 | open head | yes | 1.1: (a) grids with m > 1 and masses ≥ 0, shapes, vol additive; (c) contexts; (d) clocks, queries, tables without laws, ent; (e) catalogs; 1.3: (a) reindexings; (b) the two clauses of Invariant; (c) LocalCore with p(c, v, 0, 0) = 0 |
| 1.3 | SimultaneousFeasibilityOfPrices §§1.2, 1.5, 1.6 and 1.7 | open head | yes | 1.2: (a) tokens and forks; (c) the token catalog and offer; 1.5: (a) J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M, 1 ≤ B ≤ l, disc = 1/l; (b) l ≤ L ≤ G ≤ M; 1.6: (a) rolls, nonempty; (b) coupons and ask; (c) palettes with rate, cost, accept; 1.7: (a) menus, fitting; (b) Blanket with d·M^20; (c) Prices; (f) Cap with G^3·vol; (g) joints; (h) tickets, Holds, the contract for at most M tickets |
| 1.3 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | (a) tickets in Alphabet_32, worlds, readers; (b) internal readers, fitting sets; (c) parameter triples and width; (d) singletons fit |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 | open head | yes | (a) reindexings; (b) the two clauses of Invariant; (c) LocalCore with p(c, v, 0, 0) = 0 — used by a Check only |
| 1.4 | SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.4, 1.6 and 1.7 | open head | yes | 1.1: (a) grids with m > 1 and masses ≥ 0, shapes, vol additive; (c) contexts; (d) clocks, queries, tables without laws, ent; (e) catalogs; 1.2: (a) tokens and forks; (c) the token catalog and offer; 1.4: (b) bundles with x.ctx and x.l; (c) prices as table values at exact tests; 1.6: (a) rolls, nonempty; (b) coupons and ask; (c) palettes with rate, cost, accept; 1.7: (a) menus, fitting; (b) Blanket with d·M^20; (c) Prices; (f) Cap with G^3·vol; (g) joints; (h) tickets, Holds, the contract for at most M tickets |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | (a) tickets in Alphabet_32, worlds, readers; (b) internal readers, fitting sets; (c) parameter triples and width; (d) singletons fit |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.5 and 1.6 | open head | yes | 1.5: (a) J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M, 1 ≤ B ≤ l, disc = 1/l; (b) l ≤ L ≤ G ≤ M; 1.6: (a) rolls, nonempty; (b) coupons and ask; (c) palettes with rate, cost, accept |
| 2.5 | HyperfiniteLengthCategories 2.4 | board design | yes | (c): internal types and the standard internal type αˢ |
| 2.5 | HyperfiniteLengthCategories 2.5 | board design | yes | (a)–(d) transfer, (e) the quotation ★ |
| 2.5 | HyperfiniteLengthCategories 3.8 | board design | yes | (b): testable types; a probe is a testable internal type of level 3 |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (a): x ≼_g y iff the absolute value of x is at most s_g^n times that of y; x ≺_g y iff y ≼_g x fails; (b): ≤ₐ_g a preorder compatible with sums |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of(x), v(G); (c) order; (d) moderate and tiny, their closure, moderate at G gives moderate at G′ ≥ G |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | (a) small types, light sets, small at G gives small at G′ ≥ G; (b) residue sums, Σ_s c = res(card s)·c, hsum_s g =ₐ val Σ_s f; (d) positivity for nonempty small I |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | (a) tickets in Alphabet_32, worlds, readers; (b) internal readers, fitting sets; (c) parameter triples and width; (d) singletons fit |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | (a) observers with a fullness at a fixed triple; (b) nearness, and near ω gives at ω; (d) ready; Check on evaluation at one world |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes | (a) menus, fitting; (b) Blanket with d·M^20; (c) Prices; (f) Cap with G^3·vol; (g) joints; (h) tickets, Holds, the contract for at most M tickets |
| 2.6 | HyperfiniteLengthCategories 2.5 | board design | yes | (a)–(d) transfer, (e) the quotation ★ |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (a): x ≼_g y iff the absolute value of x is at most s_g^n times that of y; x ≺_g y iff y ≼_g x fails; (b): ≤ₐ_g a preorder compatible with sums |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of(x), v(G); (c) order; (d) moderate and tiny, their closure, moderate at G gives moderate at G′ ≥ G |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | (a) tickets in Alphabet_32, worlds, readers; (b) internal readers, fitting sets; (c) parameter triples and width; (d) singletons fit |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | (a) observers with a fullness at a fixed triple; (b) nearness, and near ω gives at ω; (d) ready; Check on evaluation at one world |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | (b) constants and linearity, exact; (c) bounded readers, no reference to the triple; (d) exact monotonicity along Good(t, w) when full holds and t fits |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 | open head | yes | (a) J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M, 1 ≤ B ≤ l, disc = 1/l; (b) l ≤ L ≤ G ≤ M — used by a Check only |
| 3.7 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | (a) grids with m > 1 and masses ≥ 0, shapes, vol additive; (c) contexts; (d) clocks, queries, tables without laws, ent; (e) catalogs |
| 3.7 | HyperfiniteLengthCategories 2.5 | board design | yes | (a)–(d) transfer, (e) the quotation ★ |
| 3.7 | HyperfiniteLengthCategories 3.6 | board design | yes | (a) internal maps, (b) predicates, (c) internal finiteness, (d) Dyn and box |
| 3.7 | HyperfiniteLengthCategories 4.11 | board design | yes | (a) the quotation preserves plots; (b), (c) logic and data |
| 3.7 | HyperfiniteLengthCategories 4.12 | board design | yes | (a) packing, (b) packs of plots, (c) sections |
| 3.7 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of(x), v(G); (c) order; (d) moderate and tiny, their closure, moderate at G gives moderate at G′ ≥ G |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (a) R_G, val with moderate values; (b) res |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | (b) lifts over a testable type; (d) small = internally finite of moderate cardinality, small gives testable |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.10 | board design | yes | (b): hsum_s f, the integral against count(s) |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | (a) small types, light sets, small at G gives small at G′ ≥ G; (b) residue sums, Σ_s c = res(card s)·c, hsum_s g =ₐ val Σ_s f; (d) positivity for nonempty small I |
| 3.8 | HyperfiniteLengthCategories 2.5 | board design | yes | (a)–(d) transfer, (e) the quotation ★ |
| 3.8 | HyperfiniteLengthCategories 3.6 | board design | yes | (a) internal maps, (b) predicates, (c) internal finiteness, (d) Dyn and box |
| 3.8 | HyperfiniteLengthCategories 4.9 | board design | yes | (a) spaces and plots, (b) laws and legal elements, (c) constructions |
| 3.8 | HyperfiniteLengthCategories 4.10 | board design | yes | (a): every internal type has the law box and is all-legal |
| 3.8 | HyperfiniteLengthCategories 4.11 | board design | yes | (a) the quotation preserves plots; (b), (c) logic and data |
| 3.8 | HyperfiniteLengthCategories 4.12 | board design | yes | (a) packing, (b) packs of plots, (c) sections |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | (b) lifts over a testable type; (d) small = internally finite of moderate cardinality, small gives testable |
| 3.8 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | (a) knobs, (b) coherence with the seven and the eight identities, (c) signature at G |
| 3.9 | SimultaneousFeasibilityOfPrices §§1.1, 1.4 and 1.6 | open head | yes | 1.1: (a) grids with m > 1 and masses ≥ 0, shapes, vol additive; (c) contexts; (d) clocks, queries, tables without laws, ent; (e) catalogs; 1.4: (b) bundles with x.ctx and x.l; (c) prices as table values at exact tests; 1.6: (a) rolls, nonempty; (b) coupons and ask; (c) palettes with rate, cost, accept |
| 3.9 | HyperfiniteLengthCategories 2.5 | board design | yes | (a)–(d) transfer, (e) the quotation ★ |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of(x), v(G); (c) order; (d) moderate and tiny, their closure, moderate at G gives moderate at G′ ≥ G |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | open head | yes | ports, reads, tests, determination, Can, ≤; T ≤ T, S ≤ S + T, pull-backs keep ≤ |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | tests bounded by d, shifted, additive; clause (o); the Check on ℤ/3 |
| 3.10 | HyperfiniteLengthCategories 2.5 | board design | yes | (a)–(d) transfer, (e) the quotation ★ |
| 3.10 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | (b) constants and linearity, exact; (c) bounded readers, no reference to the triple; (d) exact monotonicity along Good(t, w) when full holds and t fits |
| 4.11 | HyperfiniteLengthCategories 3.8 | board design | yes | (b): testable types; a probe is a testable internal type of level 3 |
| 4.11 | HyperfiniteLengthCategories 4.11 | board design | yes | (a) the quotation preserves plots; (b), (c) logic and data |
| 4.11 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | (b) lifts over a testable type; (d) small = internally finite of moderate cardinality, small gives testable |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | pins, zones, len, the action of arrows, image, kernel and product zones |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | (a) objects, (b) subobjects with ⊥ = den and ⊤ = num, a bounded lattice, (c) dim |
| 4.11 | HyperfiniteLengthCategoriesPartIII 4.16 | board design | yes | (d): joins over small index types |
| 4.11 | HyperfiniteLengthCategories 4.13 | board design | yes | (c) overspill for legal predicates on ℕˢ; its Check that standardness is not legal — used by a Check only |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | (a) U ≤ V, (b) ⊓ and ⊔, (e) dim U = len U, legal — used by a Check only |
| 4.12 | HyperfiniteLengthCategories 3.6 | board design | yes | (a) internal maps, (b) predicates, (c) internal finiteness, (d) Dyn and box |
| 4.12 | HyperfiniteLengthCategories 3.8 | board design | yes | (b): testable types; a probe is a testable internal type of level 3 |
| 4.12 | HyperfiniteLengthCategories 4.9 | board design | yes | (a) spaces and plots, (b) laws and legal elements, (c) constructions |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (a): x ≼_g y iff the absolute value of x is at most s_g^n times that of y; x ≺_g y iff y ≼_g x fails; (b): ≤ₐ_g a preorder compatible with sums |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of(x), v(G); (c) order; (d) moderate and tiny, their closure, moderate at G gives moderate at G′ ≥ G |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (a) R_G, val with moderate values; (b) res |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | (b) lifts over a testable type; (d) small = internally finite of moderate cardinality, small gives testable |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | pins, zones, len, the action of arrows, image, kernel and product zones |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | (a) U ≤ V, (b) ⊓ and ⊔, (e) dim U = len U, legal |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | (a): product zones ΠU |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | (a) tickets in Alphabet_32, worlds, readers; (b) internal readers, fitting sets; (c) parameter triples and width; (d) singletons fit |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | (a) observers with a fullness at a fixed triple; (b) nearness, and near ω gives at ω; (d) ready; Check on evaluation at one world |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | (d): the master oracle, an observer with fullness ready |
| 4.12 | HyperfiniteLengthCategoriesPartV 3.11 | board design | yes | (b): boxed families |
| 4.12 | RestrictionSpacesOfStations 2.8 | board design | yes | (a): rolling actions, ρ_t = id for t ≤ 0, push and pull |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | (b) constants and linearity, exact; (c) bounded readers, no reference to the triple; (d) exact monotonicity along Good(t, w) when full holds and t fits — used by a Check only |
| 5.13 | RestrictionSpacesOfStations 5.17 | board design | yes | (a) reduction data with depth D; (b) gauges with δ ≥ 0, lip ≥ 0, ht and the grading with rebate |
| 5.13 | SimultaneousFeasibilityOfPrices §1.6 | open head | yes | (a) rolls, nonempty; (b) coupons and ask; (c) palettes with rate, cost, accept |
| 5.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (a) R_G, val with moderate values; (b) res |
| 5.13 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | (a) small types, light sets, small at G gives small at G′ ≥ G; (b) residue sums, Σ_s c = res(card s)·c, hsum_s g =ₐ val Σ_s f; (d) positivity for nonempty small I |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | (a) U ≤ V, (b) ⊓ and ⊔, (e) dim U = len U, legal |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | (b): dim ≥ 0 and dim U = 0 iff U = ⊥ |
| 5.13 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | (d): the master oracle, an observer with fullness ready |
| 5.13 | RestrictionSpacesOfStations 5.19 | board design | yes | (a): ht(0) = 0 — used by a Check only |
| 5.14 | RestrictionSpacesOfStations 2.8 | board design | yes | (a): rolling actions, ρ_t = id for t ≤ 0, push and pull |
| 5.14 | RestrictionSpacesOfStations 5.17 | board design | yes | (a) reduction data with depth D; (b) gauges with δ ≥ 0, lip ≥ 0, ht and the grading with rebate |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | pins, zones, len, the action of arrows, image, kernel and product zones |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | (a) U ≤ V, (b) ⊓ and ⊔, (e) dim U = len U, legal |
| 5.14 | SimultaneousFeasibilityOfPrices §§1.3 and 1.7 | open head | yes | 1.3: (a) reindexings; (b) the two clauses of Invariant; (c) LocalCore with p(c, v, 0, 0) = 0; 1.7: (a) menus, fitting; (b) Blanket with d·M^20; (c) Prices; (f) Cap with G^3·vol; (g) joints; (h) tickets, Holds, the contract for at most M tickets — used by a Check only |
| 5.14 | RestrictionSpacesOfStations 5.18 | board design | yes | (c): red_p(U × V) = red_p U × red_p V — used by a Check only |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of(x), v(G); (c) order; (d) moderate and tiny, their closure, moderate at G gives moderate at G′ ≥ G |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | (b) lifts over a testable type; (d) small = internally finite of moderate cardinality, small gives testable |
| 5.15 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | (a) small types, light sets, small at G gives small at G′ ≥ G; (b) residue sums, Σ_s c = res(card s)·c, hsum_s g =ₐ val Σ_s f; (d) positivity for nonempty small I |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | pins, zones, len, the action of arrows, image, kernel and product zones |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | (a) U ≤ V, (b) ⊓ and ⊔, (e) dim U = len U, legal |
| 5.15 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | (a): product zones ΠU |
| 5.15 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | (a) grids with m > 1 and masses ≥ 0, shapes, vol additive; (c) contexts; (d) clocks, queries, tables without laws, ent; (e) catalogs — used by a Check only |
| §0.20 (the added unit) | DeligneWeightsAndPurity 0.5 | main | yes | (ii) is the case of a countable field, M = ℂ, κ = 𝔠 of (vi); (iii) gives the cardinality of the algebraic closure of ℚ_p |

## Output of the checks

    depcheck: 132 roadmaps, 677 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
    sections: 0 finding(s) against 1316d243592c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Every supplier named is on main (DeligneWeightsAndPurity) or earlier in the merge order than this roadmap.

## Verified sound

- Declarations read: 3 of 3 in `Suggested.lean`; no `set_option`, no `lemma`, no sorry'd data, no `variable`; the one imported module exists at the pin; every Lean name is in the README and every backticked name of the roadmap's own is declared.
- Targets read: all 15 sections (1.1–5.15), the Conventions with the translation table of the family's numbering (each row matched to the suppliers' headings), the section on the manuscript, the consumers, scope and contracts (688 lines), and the added unit with its record.
- Checks tested: 51 of 51 in the README, the 3 convention witnesses and 4 of 4 in the unit; none false, none vacuous.
- Library declarations checked at the pins: the 20 of Mathlib named for 1.1 and 1.4, each in the file the contracts give (`Function.graph_injective` is in Mathlib/Basic/Rel.lean; `Cardinal.beth_succ` exists and is deprecated); the 10 `LinearMap` definitions; 9 further Mathlib declarations of the unit (`mem_closure_iff_seq_limit`, `tendsto_nhds_unique`, `UniformSpace.Completion.denseRange_coe`, `continuum_le_cardinal_of_nontriviallyNormedField`, `AlgEquiv.lift_trdeg_eq`, `faithfulSMul_iff_algebraMap_injective`, `IsTranscendenceBasis.lift_cardinalMk_eq_max_lift`, `Algebra.IsAlgebraic.cardinalMk_le_max`, `Cardinal.continuum_power_aleph0`); 9 of Tau Ceti with their hypotheses (`TauCeti.IsAlgClosed.exists_ringEquiv_extend` asks `Countable K` and an uncountable E; `TauCeti.mk_le_continuum_of_secondCountableTopology` asks second countable and T₀).
- Locators verified: 25 into OAI26TSF, each read at the printed page (Definition 7.5, p. 130; §7.3.3, p. 131; §10.1.1, p. 271; Definition 10.4 and the table hypothesis, p. 273; §10.2.1 with the cumulative hierarchy and the residue field at one scale, and Definition 10.8, p. 277; Definitions 10.9–10.12, p. 278; Definition 10.13, the two height inequalities and §10.2.2, p. 279; Theorem 10.14 and the paragraphs after it, p. 280; five levels, the acyclic diagram and Definition 10.15, p. 281; Definition 10.19, p. 282; Definition 10.20, p. 283; §10.3, pp. 290 and 292, with the scales e_50, e_17, e_13, e_9); ECD Remark 4.3, printed p. 20; Stacks Tags 09GU, 09GV, 030F, 030M.
- OAI26lib: 21 files opened at the commit the manifest names (ShelfSpace, Frame, Qualified, Narrow, Countable, Digest, Reader, Bounded, Carrier, Ops, Wire, IndexLaw, Ore, Voice, Commands, Chute of EllipticRank/FQ; XTR/Iter; Low/Compiler; Particle/Ready; RankCircuits/EC/Extend; and FQ/Finish for the name `FQ.delivery`). The definitions of 1.1, 1.2, 1.4(b), 3.9, 3.10, 4.11, 4.12 and 5.15(b)–(c) agree with them field by field, the declarations that the Locators lines of 1.2, 1.3, 1.4, 3.7, 3.8, 3.9 and 3.10 name in these files exist there, none of the files opened has a `sorry`, an `axiom` or `native_decide`, and `mk_Cp`, `extend_pair_inj` (countable K, cardinality 𝔠) and `exists_of_fixed` are in Extend.lean as 1.1 says.
- Sibling citations checked: 100 rows above, against 10 roadmaps. Comparisons: PerfectoidSpaces §P6.2 and BelyiMaps §10.5 on main say what the Scope section says; BooleanCircuitsAndBitArithmetic has the selector in its Conventions and §§1.2 (subfunctions), 1.3 (composition), 3.4 (a layered run) at its open head. Every named consumer and planned owner has a folder on the board; TateShafarevichFiniteness is on main.
- The addition: §0.20 follows `### 0.19.`, the last unit of Layer DWP.0 on main, in the form of that unit (heading, Checks, needs line, sources line); main mentions `0.20` only after the name of another roadmap; it has no record line, no gap wording and no hidden text; its sources are cited with locators the README's References give; the supplier's `Suggested.lean` owes no declaration for it. No roadmap, Mathlib or Tau Ceti states its three clauses in this generality: Tau Ceti has the countable case of (vi), the perfect case of (vii), and the bound of a second-countable T₀ space by 𝔠.
- Ownership: no roadmap on main or open declares a level-of-cardinality predicate or an object of 1.2–5.15 (searched by object), and no fully qualified name of `Suggested.lean` is shared.
- Policy: the pull request changes only the package folder; no process words, pull-request numbers, machine paths, `lemma` or `set_option` in the README, the Lean file or the unit.
- Filed text: 17 sections compared; departures: none
- The 17 sections are the preamble and §§1–16 of the filed text of board issue 41566. Where the README is more precise than the filed wording, the library settles the reading: (bot) of §12(b) is over a probe, and the arrows of (image, kernel) are legal.

## Not verifiable

- OAI26lib: GhostSpace, Input, Good, Mill, Plant and Delivery of EllipticRank/FQ were not reopened in this round (pass a of round 1 compared them); the status T1 of 2.5, 2.6 and 5.15's statement rests on that reading and on the filed text.
- The five suppliers read as board designs may change ids when packaged; the citations hold for the designs as they stand at this head.
- No Lean was run in this pass; types were compared with the elaborated signatures recorded for this head.

## Source issues

- **Gap** in Stacks at Lemma 27.3 of the chapter Fields (Tag 030M): the source says the purely inseparable subextension is the fixed field of the automorphism group and leaves the verification out; it should be supplied with the argument that this fixed field is purely inseparable over the base; affects nothing.

## For the human reviewers

- Licence: the README restates the library's structures field by field and in their field order (Compiler, Chute, Voice, Spine; OAI26lib, EllipticRank/FQ and Low). The repository is Apache-2.0 and the files carry no copyright line.
- Licence: `HasLevel.sigma` and `HasLevel.arrow` correspond to `Space.sigma` and `Space.arrow` of OAI26lib, EllipticRank/FQ/ShelfSpace.lean, under another name, with ℶ_n for the alphabets and two universes.
- Licence: the account of Theorem 10.14 in "Relation to the manuscript" lists the theorem's assertions in the theorem's order, in other words (OAI26TSF p. 280, lines 13949–13962); longest shared run 5 words.
- Not tested: 6 of the 24 library files the README restates were not reopened in this round (listed under "Not verifiable").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6aa3ff5b6cdfb3dce303e3393892eb735b5e5cf0", "job": "RT-GlobalAndLocalRegisters~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
