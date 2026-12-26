<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45771#issuecomment-8082405947 -->
Red team round 2 pass a (claude) of 6aa3ff5

Verdict: accepted

**Source independence:** 15 passages compared with 4 sources (OAI26TSF, OAI26lib, ECD, Stacks), none shared (longest common runs: "additive on short exact sequences", 5 words, in the restatement of Theorem 10.14; "need not be additive", 4 words, beside a docstring of the library's naming structure); largest share OAI26lib, the Locators line of all 15 sections, against 14 sections for OAI26TSF; contents compared with the file list of OAI26lib's folders EllipticRank/FQ, XTR and Low and with OAI26TSF §§10.1–10.3: independent (three library files feed two or three sections each, 4.11 and 4.12 come from two other folders, Definition 10.10 ↔ 4.12 and Theorem 10.14 ↔ 3.8/5.15 stand out of the manuscript's order, and the order 1.1 → 1.4, 1.3 → 2.5 → 2.6, 2.5 → 3.7 → 3.8, 3.9 → 3.10, 4.11 and 4.12 → 5.13 → 5.14 → 5.15 is the one the needs lines force).

**Research link:** The delivery class is the formal counterpart of Theorem 10.14 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", and is one input of that collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; this rests on the README's Summary and on OAI26TSF §10.2, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (OpenAI Math Release, repository openai/math, unrefereed; verified from the manuscript and eight library files read), which carry every headline. Field: mathematics (cardinal arithmetic, nonstandard models, lattices of subobjects). The supplier addition rests on the Stacks project and arXiv:1709.07343v4, both read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and three format notes, none blocking. Every finding and remark of round 1 is repaired at this head (one small correction applied differently, for a reason I reproduced). The full pass was run again: every statement, route and Check recomputed, every supplier section opened, eight files of the formal library read anew and compared field by field with Layers 1–5, the manuscript's locators read at their printed pages. No statement, route, Check or sentence of commentary was found false.

Source independence: 15 passages compared with 4 sources (OAI26TSF, OAI26lib, ECD, Stacks), none shared (longest common runs: "additive on short exact sequences", 5 words, in the restatement of Theorem 10.14; "need not be additive", 4 words, beside a docstring of the library's naming structure); largest share OAI26lib, the Locators line of all 15 sections, against 14 sections for OAI26TSF; contents compared with the file list of OAI26lib's folders EllipticRank/FQ, XTR and Low and with OAI26TSF §§10.1–10.3: independent (three library files feed two or three sections each, 4.11 and 4.12 come from two other folders, Definition 10.10 ↔ 4.12 and Theorem 10.14 ↔ 3.8/5.15 stand out of the manuscript's order, and the order 1.1 → 1.4, 1.3 → 2.5 → 2.6, 2.5 → 3.7 → 3.8, 3.9 → 3.10, 4.11 and 4.12 → 5.13 → 5.14 → 5.15 is the one the needs lines force).

Research link: The delivery class is the formal counterpart of Theorem 10.14 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", and is one input of that collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; this rests on the README's Summary and on OAI26TSF §10.2, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (OpenAI Math Release, repository openai/math, unrefereed; verified from the manuscript and eight library files read), which carry every headline. Field: mathematics (cardinal arithmetic, nonstandard models, lattices of subobjects). The supplier addition rests on the Stacks project and arXiv:1709.07343v4, both read.

## The findings and remarks of round 1, at this head

- **Pass a, F01 (P2), the Check "1/M is tiny" of 2.6: repaired.** The Check now reads "That 1/M is infinitesimal needs no field of this kind: M ≥ Γ ≥ L ≥ l ≥ J … and J is infinite (2.5). What 1 ≺_v(G) Γ adds is tininess at G. Without it, G could be the scale of M … then 1/M ≥ v(G)^(−n) for some standard n" (README line 243). Recomputed: SimultaneousFeasibilityOfPrices §1.5(a)–(b) gives 10^6 ≤ J ≤ l ≤ L ≤ G ≤ M; 1 ≺ J at g = 2 says J > 2^n for all standard n (HyperfiniteLengthCategoriesPartII §1.1(a): x ≼_g y when the absolute value of x is at most s_g^n times that of y); so 1/M ≤ 1/J is infinitesimal. At G = of(M), M ≤ v(G)^k for some k (§1.2(b): v(of(x)) is equivalent to x), so 1/M ≥ v(G)^(−k) and is not tiny. No new error; the Needs line and the Dependencies paragraph now list SimultaneousFeasibilityOfPrices §1.5 for this Check.
- **Pass b, F01 (P2), the Check "subtotal, computed" of 3.8: repaired.** "a register a with at least one slot, so that its signal group Sig(a) is nonzero (the modulus of the grid is > 1) … At a register without slots, such as the empty register, Sig(a) = 0, every arrow into it is 0, and the two rules cannot be told apart" (line 307); the next Check now writes "a register a with Sig(a) ≠ 0" (line 308). Recomputed: coord : Sig(α) ≅ (slots → ℤ/m) with m > 1 (SimultaneousFeasibilityOfPrices §1.1(a)); one slot and m = 2 give Sig = ℤ/2, where codiag∘single_0(1) = 1 ≠ 0; no slot gives Sig = 0, where 0 = id. No new error.
- **Pass a, C01: repaired.** "its clause (d) needs Mathlib only, and its clause (e) needs Mathlib and the alphabets" (line 175).
- **Pass a, C02 and pass b, C02: repaired (applied differently).** The Needs line of 1.1 still cites "DeligneWeightsAndPurity Layer DWP.0 (its section on …, which this roadmap adds)" (line 72), while the route (line 67), the Dependencies paragraph (line 175) and the contracts (line 680) write §0.20. The repair's reason is that the section check reads the supplier as it is on main, where the added section does not exist yet, and reports the id form as unresolved. I ran the same check on a copy with the id form on that line and it answered "UNRESOLVED: TauCetiRoadmap/GlobalAndLocalRegisters/README.md:72: DeligneWeightsAndPurity §0.20: mentioned in the README, never defined", one finding; on the head as it stands it reports none (output below). So the reason holds; the line is true as written, and the port, which writes the unit, can give it the id.
- **Pass a, C03 and pass b, C01: repaired.** `Suggested.lean` now declares `HasLevel`, `HasLevel.sigma` and `HasLevel.arrow` only; its docstring says that the clauses for lists, sets of subsets and ℂ_p "follow in one step … they are README targets only"; README 1.1(b) names the two remaining Lean clauses and 1.1(c) names none. The one import, `Mathlib.SetTheory.Cardinal.Aleph`, exists at the pin.
- **Pass a, C04: repaired.** "legal wires a, b and legal arrows f over P" (line 427); the library's field `imageKer` has `Legal f` beside `Legal a` and `Legal b` (OAI26lib, EllipticRank/Low/Compiler.lean, read again).
- **Pass a, C05 and pass b, C03: repaired.** The unit's route of (v) now ends "Applied to the completion of a first-countable Hausdorff uniform additive group, in which the image of a dense subset of the group is dense, (v) gives the bound of PerfectoidSpaces §P6.2 (completion cardinality)." Checked against PerfectoidSpaces §P6.2 on main (`IsUniformAddGroup`, `T2Space`, `FirstCountableTopology`, a dense subset of cardinality ≤ λ): the completion is first countable and Hausdorff and the image of a dense subset is dense in it, so the sentence is true.
- **Pass a, C06: repaired.** Clause (vi) of the unit: "this equivalence is cited, from Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` and Mathlib `AlgEquiv.lift_trdeg_eq`. Prove that the two degrees are equal, both being κ, when #L = #M = κ > max(#K, ℵ₀)". Both declarations exist at the pins with the hypotheses stated.
- **Pass b, C04: repaired.** HyperfiniteLengthCategoriesPartIII 2.6 is on the Needs line of 4.12 (line 441), in its Dependencies sentence (line 459) and in the contract entry (line 642); §2.6(a) defines U ≤ V and §2.6(e) sets dim U = len U.
- **Pass a, N01 and pass b, N01: repaired.** Each Check-only use is on its Needs line with "(for the … Check only)" (1.3, 2.6, 4.11, 4.12, 5.13, 5.14, 5.15) and in the Dependencies paragraphs; each was opened (table below).
- **Pass a, N02: repaired.** References: "030M (a normal algebraic extension is Galois over a purely inseparable subextension, which its proof takes to be the fixed field of the automorphism group)"; Stacks line 1758 states the lemma and line 1763 sets E_insep to the fixed field.
- **Pass b, N02: repaired.** "a probe read is admitted for book exactly when book holds of its label" (line 115).

No repair introduced a false sentence: the changed Checks, the changed clause of 4.12(b), the two changed sentences of the unit and the shortened Lean file were each recomputed (tables below).

## C01 — The contract entry "From Tau Ceti" says that all the declarations it lists are cited in DeligneWeightsAndPurity §0.20, and two of them are not

A reader who opens the added unit to see how `PadicComplex.separableSpace` and `TauCeti.mk_le_continuum_of_secondCountableTopology` are used finds neither there. The entry (README line 620) closes with "These are cited in DeligneWeightsAndPurity §0.20, not in a route of this roadmap." The unit names seven of the nine declarations of the entry; its route for #ℂ_p ≤ 𝔠 goes through the completion of ℚ̄_p and `TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic`, not through separability. The two declarations are named only in this README's Scope paragraph ("gives #ℂ_p ≤ 𝔠 by another route", line 603) and in the docstring of `Suggested.lean`. The sentence would be true as "The first seven are cited in DeligneWeightsAndPurity §0.20; the last two give #ℂ_p ≤ 𝔠 by the other route noted under Scope; none is used in a route of this roadmap."

## C02 — The first headline of the Summary is the closure rules for every infinite cardinal κ (1.1(d)), and `Suggested.lean` states their case κ = ℶ_n (1.1(b)) without saying so

The Summary's bullet on levels of cardinality (line 7) is 1.1(d): closure under dependent sums and the bound 2^κ for function types, for every infinite κ. The Lean file states `HasLevel.sigma` and `HasLevel.arrow`, which are that statement at κ = ℶ_n, and its docstring speaks of README 1.1(b) only. The two Lean statements agree with 1.1(b) as written, so nothing stated is wrong; but the general form is statable against Mathlib's cardinals with the same binders (a cardinal κ with ℵ₀ ≤ κ in place of ℶ_n, with the lifts) and is not one step from the library either, since it needs the same universe lifts. The author would either state the two clauses for κ (the level forms then follow by unfolding `HasLevel`, and could stay as they are or go), or add one sentence to the module docstring saying that the general form 1.1(d) is a README target and that the file tests its case κ = ℶ_n.

## N01 — "Exact test" is used without a definition, and in two senses

The Conventions define ex(d, f), the test with one exact read. 1.2(a) says "the test 0 and every exact test are qualified", which reads as tests ex(d, f); the first Check of 1.2 ("the qualified tests are the exact tests") and the third Check of 1.3 ("the blocks of j have exact tests only") are true only for "test all of whose reads are exact" (0 and sums included). One clause in 1.2(a) defining the term in the second sense would settle it.

## N02 — Two Needs lines omit a supplier section that the statement uses directly

1.3 speaks of tables on queries, of vol(t) and of the block of a query (SimultaneousFeasibilityOfPrices §§1.1 and 1.4), and lists §§1.2, 1.5, 1.6 and 1.7 of that roadmap; 4.12 fixes "a signature K at G" (HyperfiniteLengthCategoriesPartIII §1.2) and lists §§2.4, 2.6 and 4.15 of that roadmap. The edges to both roadmaps exist, so the order is unaffected.

## N03 — `Cardinal.beth_succ`, on the Needs line of 1.1 and in the contracts, is deprecated at the pinned Mathlib in favour of `Cardinal.beth_add_one`; it still exists there

## Questions for the author

- The third Check of 5.15 ends "the class has content through the inputs that exist". No section of this roadmap, and no supplier section I opened, states that an input exists (it needs the proposition ready, a palette whose contract holds for 1.4, and an internal frame with J infinite and Γ not moderate at a scale at which L is moderate). Which roadmap of the family states the existence of an input? If none does, the sentence would read "the class has content as soon as an input exists". I could not settle this: the later parts of the family are on the board as filed targets only, and their filed texts say "for every input" throughout.

## Tables of the pass

### Declarations of Suggested.lean

The file has no `variable`, `include` or section binder: every binder is in the declaration's own signature. I compared each elaborated type recorded for this head with its README statement and ran no Lean.

| declaration | section and context | README | values computed | result |
| --- | --- | --- | --- | --- |
| `HasLevel` (def, real body) | Layer 1; `α : Type u`, `n : ℕ`; `#α ≤ ℶ_n` in universe u | 1.1 with (e) | n = 0: ℶ_0 = ℵ₀, countability; α = ℝ: 𝔠 ≤ ℵ₀ false at n = 0, 𝔠 ≤ ℶ_1 = 𝔠 true at n = 1; α empty: 0 ≤ ℶ_n; α = Set ℝ: 2^𝔠 ≤ ℶ_1 false, ≤ ℶ_2 true | agrees with 1.1 through (e) |
| `HasLevel.sigma` | Layer 1; `α : Type u`, `β : α → Type v`, conclusion in `max u v` | 1.1(b) | α empty: 0; α = β a = ℕ, n = 0: ℵ₀·ℵ₀ = ℵ₀; α = ℝ, fibres ℝ, n = 1: 𝔠·𝔠 = 𝔠; α = Bool: the binary sum; constant β: the product | true; not one step (lifts) |
| `HasLevel.arrow` | Layer 1; `α : Type u`, `β : Type v` | 1.1(b) | α empty: 1 ≤ ℶ_(n+1); β empty, α nonempty: 0; α = β = ℕ, n = 0: ℵ₀^ℵ₀ = 𝔠 = ℶ_1; α = β = ℝ, n = 1: 𝔠^𝔠 = 2^𝔠 = ℶ_2; ℕ → ℝ: 𝔠 < ℶ_2, the bound is not sharp | true; not one step |

Headline theorems of the README (Summary): levels of cardinality (1.1), existence of price readers (1.4), evaluation against good worlds (2.6(d)–(e)), the register signature (3.8). The first is stated in its level form (C02); the module docstring names the other three, the alphabets and A_inf as not statable, each with the carriers it lacks. I confirmed that the pinned Mathlib and Tau Ceti have no palette, inventory contract, oracle ticket, internal type with transfer, scale with residue field, or signature at a scale. No stand-in, no sorry'd data, no `set_option`, `theorem` throughout.

### Statements, routes and Checks of the README and of the unit

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b), (d), (e) | κ = ℵ₀, 𝔠; α empty; List (Fin 1); Set ℝ; ℕ → ℝ; n = 0, 1 | κ + κ = κ·κ = κ; #List(Fin 1) = ℵ₀; 2^𝔠 > 𝔠; 𝔠^ℵ₀ = 𝔠; #Alphabet_0 = ℵ₀ = ℶ_0, #Alphabet_1 = 2^ℵ₀ = ℶ_1 | true | C02 on the Lean form |
| 1.1(c), (f) | A_inf ⊆ (ℤ → ℂ_p) (PressureLawsAndTaggedPackets §1.4: W(A) a set of x : ℤ → A, ghost_j(x) = x(j)) | (c): ℤ and ℂ_p of level m ≥ 1 give level m + 1 ≥ 2; (f): 𝔠^ℵ₀ = 𝔠 = ℶ_1 | true, (f) sharper | none |
| 1.2(b), (d) levels | Ω finite; Key and value groups of level 6; W of level 6 | Ω → Set Ω finite; Σ over Key of (finite → level 6): level 6 ≤ 7; codes: level ≤ 7 | level 7 holds as an upper bound | none |
| 1.2(c), (e) and Checks | parity on {0, 1, 2}; book false everywhere; a context indexed by a type other than Fin n with test 0 | fibres {0, 2}, {1}: same partition as f; qualified = all reads exact; table 0 on rendered queries and 1 elsewhere: p(q) = 1, p at its reindexing = 0, second clause of Invariant fails | true | N01 |
| 1.3(a)–(c) and Checks | empty query; token of volume 0; add(j) with a probe at a place; no marks | Clamp(·, 0) gives the absolute value of cost ≤ 0·M^20 = 0; 0 ≤ spend ≤ Γ^3·0; Clamp bounds depths by d and starts in absolute value (SimultaneousFeasibilityOfPrices §1.7(a)), as 1.3(b) writes | true; agrees with the library's `Requested`, `Reader`, `Frame` | N02 |
| 1.4 | levels; n = 29; two tickets with one screen; a world of more than M tickets; a menu ticket | slots 6, codes 7, digests 8, sets of digests 9 ≤ 32; 29 + 3 = 32; only post(pre(post t)) = post t is used; contract at ∅; Prices holds stitched tests with arbitrary probes, which is why the menus won are a component of the digest | true | none |
| 2.5 | A = 1; J finite; Γ ≤ 1 | J ≼ 1 ≤ A contradicts A ≺ J; l ≤ l^32 needs l ≥ 1, from l ≥ J > 1; Γ ≤ Γ^64 needs Γ ≥ 1, from 1 ≺_v(G) Γ | true; agrees with the library's `Input`, `j_size`, `g_size`, `d_size`, `d_eq` | none |
| 2.5 Checks | d = 1/l; G = ⊥ | l ≥ J infinite, l ≤ L moderate: d infinitesimal, not tiny, res d ≠ 0 and res d ≤ 1/n; at ⊥ moderate means finite, L infinite | true | none |
| 2.6(a)–(e) | c = ω.eval f − 1/M; evaluation at the empty world, fullness False; G = of(M) | ω.eval f ≤ ω.eval f − 1/M false as M > 0; Good({x}, w) gives card w ≤ ν ≤ M; the reader 0 on Done and 1 elsewhere gives 1 ≤ₐ 0; at of(M), 1/M ≥ v(G)^(−k) | true; fullness needed; agrees with the library's `honored`, `optimistic_on`, `eval_on`, `eval_le`, `le_eval` | none |
| 3.7 | I empty; I = ℕˢ; a shape of volume Γ; an internal family of moderate values over [N], N moderate | volume 0; pi₀ = the empty shape; Γ not moderate; a uniform exponent exists by underspill, so the hyper sum is moderate, as the residue sum of HyperfiniteLengthCategoriesPartII §4.12(b) encodes | true | none |
| 3.8 | I = [2], p = {0}; Sig(a) = ℤ/2; Sig(a) = 0; I = ℕˢ | x_0 + x_1 = x_1 + x_0; the wrong rule gives codiag = 0 against codiag∘single_0(1) = 1; on 0 the rules agree; eval_0∘diag = 0 ≠ id on ℤ/2 | true; the eight identities are those of HyperfiniteLengthCategoriesPartIII §1.2(b), in its order | none |
| 3.9 | x fine, y not; nil; single k | count(prod) − count(x) = count(y) not moderate; count 0, cap 0, cost 0 | true | none |
| 3.10 | ℤ/2 named by ℤ (one slot, one hidden repetition, m = 2: Label = ℤ/2); wait(t, −1); indicator of 0 on ℤ/3; empty and full mask | code(1 + 1) = 0 ≠ 2; shift by +1 gives depth 1 > 0; f(1) = f(2) = 0, f(1 − 1) = 1, f(1 − 2) = 0; zero command and ex(0, cast) | true; agrees with the library's `Voice`, `joint`, `Valid`, `tap`, `blind`, `stereo`, `beam`, `meter`, `waitCmd`, `Clear` | none |
| 4.11 | D = 0; c true, c false; c = "p is standard"; ⊤ = ⊥ | no t < 0; (f ⊓ ⊤) ⊔ (g ⊓ ⊥) = f, and g; dimension dim V > 0 at standard p and 0 elsewhere: an internal g with res∘g equal to it exceeds val(dim V)/2 exactly at the standard numbers, not an internal set; Sub V a point | true | none |
| 4.12 and Checks | Readout(0, W); hot budget; ⊥ | r = 0: master.eval 0 = 0, W(i, res 0) = W(i, 0); conversely at the master oracle itself, res of a tiny element is 0; Fast(d) ⇒ Fast(0) ⇒ Fast(e), e ≥ 0; (bot) with (sparse) | true; every clause agrees with the library's `Readout`, `Compiler`, `Catalog`, `Cold`, `Hot`, `Pairing` | N02 |
| 5.13 and Checks | constant on nonempty Ω; empty register; U = ⊥ | res(card Ω)·c/res(card Ω) = c with res(card Ω) > 0; dim U ≤ res 0 = 0 gives U = ⊥; (vi) reads val(−2·lip·ask) ≤ₐ S, as ht ⊥ = 0 | true; every field agrees with the library's `Mill` | none |
| 5.14 and Checks | t = u = 0; d = 0; stereo(0, 0) | beam(x, 0, v) has test 0 and starts 0 on a context of count(x) ≤ M ≤ M^5 seed slots, where LocalCore gives 0; so master.eval(meter) =ₐ 0 = val(dim red − dim red); pull(U, 0, V) = U ⊓ V as ρ_0 = id; red_p(U × V) = red_p U × red_p V | consistent; every field agrees with the library's `Plant` | none |
| 5.15 and Checks | G′ = G; G′ < G with a colour of positive mass m moderate at G; every positive mass not moderate | identity chute; N = ⌈v(G)/m⌉: v(G) ≤ N·m < v(G) + m, moderate at G, not at G′; otherwise N = 1 and every register has volume 0 | true | question above, on the third Check |
| Relation to the manuscript (1)–(6) | Theorem 10.14 and the paragraphs after it; the second height inequality; §10.3 | degree −h, h(A) + h(B) ≥ h(A + B) + h(A ∩ B): supermodularity of −h, e_16-Lipschitz; factor 1 − e_15⁻¹ on h(y) + h(z); e_50, e_17 with a quotient, e_13, e_9 | true to OAI26TSF lines 13949–13993, 13926–13929, 14571–14577 | none |
| §0.20(v) of the unit | ℝ ⊇ ℚ; an indiscrete space with more than 𝔠 points; D empty; a completion of a first-countable Hausdorff uniform group | 𝔠 = ℵ₀^ℵ₀; 1^ℵ₀ = 1 < #Y; 0 ≤ 0; the bound of PerfectoidSpaces §P6.2 | true; Hausdorff needed | none |
| §0.20(vi) of the unit | ℚ̄ and the closure of ℚ(x); K = ℚ, κ = 𝔠; K a finite field, s empty | degrees 0 ≠ 1; #s = κ from κ = max(#K, #s, ℵ₀) with s nonempty; an algebraic L has #L ≤ max(#K, ℵ₀) < κ | true | none |
| §0.20(vii) of the unit | characteristic 0 (q = 1); k = 𝔽_p(t); z transcendental | fixed field k; t^(1/p) fixed and not in k; z ↦ z + 1; fixed field = k exactly when k is perfect | true | none |

### Supplier citations of the needs lines

"Board design" is the supplier's accepted design text on the board (the supplier is earlier in the merge order and has no folder on main or in an open pull request); "open head" the head of the open pull request that adds the roadmap; "main" the roadmap repository's main. Every row was opened in this pass.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 1.1 | board design, §1.1(a) | yes | Alphabet_0 = ℕ, Alphabet_(n+1) the set of subsets |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | open head | yes | W(A) ⊆ (ℤ → A), ghost_j(x) = x(j), A_inf = W(ℂ_p) |
| 1.1 | DeligneWeightsAndPurity §0.5 | main | yes | clause (iii), #ℚ̄_ℓ = 𝔠, on which §0.20 rests |
| 1.1 | DeligneWeightsAndPurity Layer DWP.0 (the section this roadmap adds, §0.20) | the unit of this package; 0.20 is free after `### 0.19.` on main, where it occurs only after another roadmap's name | yes, clause (v) | cited by layer and description on this line, by id elsewhere |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | open head | yes | ports, exact and probe reads, tests, pull-back, retiming, shift, determination, Can, ≤ |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | clause (o): transitivity, 0 ≤ T, the sum rule, exact(d, f) ≤ T iff T determines f at depth d |
| 1.2 | SimultaneousFeasibilityOfPrices §§1.1 and 1.3 | open head | yes | slot lists, contexts, clocks, queries, tables without laws; reindexings, the two clauses of Invariant |
| 1.3 | SimultaneousFeasibilityOfPrices §§1.2, 1.5, 1.6 and 1.7 | open head | yes | token catalog and offer; the scale; palettes; Clamp, Blanket (d·M^20), Cap (G^3·vol), joints, tickets, Holds |
| 1.3 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | tickets in Alphabet_32, worlds, readers |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 (first Check) | open head | yes | LocalCore: p(c, v, 0, 0) = 0 |
| 1.4 | SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.4, 1.6 and 1.7 | open head | yes | codes of shapes, finite colours and alphabets; tokens as trees; prices as table values at exact reads; ask of a coupon; the contract for sets of at most M tickets, ∅ included |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | oracle tickets are elements of Alphabet_32 |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.5 and 1.6 | open head | yes | J ≤ l, l^32 ≤ L, G^64 ≤ M, 1 ≤ B ≤ l, disc = 1/l; rolls |
| 2.5 | HyperfiniteLengthCategories 2.4 | board design | yes | standard internal types (c) |
| 2.5 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer and the quotation |
| 2.5 | HyperfiniteLengthCategories 3.8 | board design | yes | testable types (b) |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | the four relations (a) and their laws (b) |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales (b), moderate and tiny (d), v(⊥) = 2 |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | light sets (a) |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | width (c) |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | ready (d) |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes | Holds at menu(m) is Prices(E, m, p) |
| 2.6 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≤ₐ a preorder compatible with sums (b) |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | tiny (d); of(x) and v(of(x)) (b), in the second Check |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | parameter triples (c), internal singletons fit (d) |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | observers with a fullness (a); the Check on evaluation at one world, fullness False |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | constants and linearity (b), bounded readers (c), monotonicity along Good(t, w) when full holds and t fits (d) |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 (second Check) | open head | yes | (b): l ≤ L ≤ G ≤ M |
| 3.7 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | vol additive on products and indexed products (a) |
| 3.7 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 3.7 | HyperfiniteLengthCategories 3.6 | board design | yes | internal finiteness (c) |
| 3.7 | HyperfiniteLengthCategories 4.11 | board design | yes | closure rules |
| 3.7 | HyperfiniteLengthCategories 4.12 | board design | yes | packing (a): pack(f) = f for legal f on a testable type |
| 3.7 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate closed under sums, tiny are moderate (d) |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | val has moderate values (a) |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types are internally finite and testable (d); res∘f legal (b) |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.10 | board design | yes | hsum_s f |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | hsum_s g =ₐ val Σ_s f (b) |
| 3.8 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 3.8 | HyperfiniteLengthCategories 3.6 | board design | yes | Dyn and box (d) |
| 3.8 | HyperfiniteLengthCategories 4.9 | board design | yes | laws and constructions of spaces (b), (c) |
| 3.8 | HyperfiniteLengthCategories 4.10 | board design | yes | every internal type has the law box and is all-legal (a) |
| 3.8 | HyperfiniteLengthCategories 4.11 | board design | yes | the quotation preserves plots (a) |
| 3.8 | HyperfiniteLengthCategories 4.12 | board design | yes | packing (a), and its clauses on packs and sections |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small implies testable (d) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | knobs (a), the seven and the eight identities (b), signatures at G (c) |
| 3.9 | SimultaneousFeasibilityOfPrices §§1.1, 1.4 and 1.6 | open head | yes | ent_p (d); bundles with x.ctx and x.l (b); rate and cost of a palette (c) |
| 3.9 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate closed under sums and differences (d) |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | open head | yes | pull-backs preserve ≤ |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | bounded by d, additive tests, shifts preserve ≤; the Check on ℤ/3 |
| 3.10 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 3.10 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | bounded readers (c) |
| 4.11 | HyperfiniteLengthCategories 3.8 | board design | yes | testable types |
| 4.11 | HyperfiniteLengthCategories 4.11 | board design | yes | closure rules |
| 4.11 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types (d); lifts over a testable type (b), in the third Check |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | length categories, axiom (L) |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | Sub V a bounded lattice, ⊥ = den, ⊤ = num (b); dim (c) |
| 4.11 | HyperfiniteLengthCategoriesPartIII 4.16 | board design | yes | joins over small types (d) |
| 4.11 | HyperfiniteLengthCategories 4.13 (third Check) | board design | yes | overspill (c); the Check that "k = std(n) for some n" is not legal |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.6 (third Check) | board design | yes | dim U = len U, dim legal (e) |
| 4.12 | HyperfiniteLengthCategories 3.6 | board design | yes | internal maps and predicates, box |
| 4.12 | HyperfiniteLengthCategories 3.8 | board design | yes | a probe is a testable internal type of level 3 (b) |
| 4.12 | HyperfiniteLengthCategories 4.9 | board design | yes | legal families |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, =ₐ |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, moderate |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (0 off the moderate elements), val |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types, legal residue families |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | image, ker, ×, ⊥ of zones (Z); axiom (L) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | U ≤ V (a), dim (e), for (window) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | product zones (a) |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | internal readers (b) |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | "near ω", and that what holds near ω holds at ω (b) |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | the master oracle (d) |
| 4.12 | HyperfiniteLengthCategoriesPartV 3.11 | board design | yes | boxed families (b) |
| 4.12 | RestrictionSpacesOfStations 2.8 | board design | yes | rolling actions with push and pull (a) |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.4 (first Check) | board design | yes | ω.eval(constant x) = x (b) |
| 5.13 | RestrictionSpacesOfStations 5.17 | board design | yes | reduction data with depth D ≥ 0 (a); gauges with δ, lip, ht for labels light at G (b) |
| 5.13 | SimultaneousFeasibilityOfPrices §1.6 | open head | yes | coupons and accept (b), (c); nonempty rolls (a); the README's coupon has one dst for all ω, a case of the supplier's |
| 5.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | res, val |
| 5.13 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | Σ_s c = res(card s)·c (b); res(card) > 0 for nonempty small types (d) |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | lattice of zones, dim |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | dim ≥ 0, dim U = 0 iff U = ⊥ (b) |
| 5.13 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | the master oracle |
| 5.13 | RestrictionSpacesOfStations 5.19 (third Check) | board design | yes | ht(0) = 0 (a) |
| 5.14 | RestrictionSpacesOfStations 2.8 | board design | yes | pull(U, t, V); ρ_t(x) = x for t ≤ 0 |
| 5.14 | RestrictionSpacesOfStations 5.17 | board design | yes | red_p |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | ker, × of zones |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | ≤, ⊓, ⊔ |
| 5.14 | SimultaneousFeasibilityOfPrices §§1.3 and 1.7 (first Check) | open head | yes | the zero law of LocalCore; Prices at a menu: Local on contexts of at most M^5 slots whose key slots are tokens of the menu or seeds |
| 5.14 | RestrictionSpacesOfStations 5.18 (third Check) | board design | yes | red_p(U × V) = red_p U × red_p V (c) |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | order of scales (c); moderate at G gives moderate at G′ ≥ G (d) |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types |
| 5.15 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | small at G gives small at G′ ≥ G (a) |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | zones, image, ker |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | ⊔, ⊓, ⊥ |
| 5.15 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | product zones |
| 5.15 | SimultaneousFeasibilityOfPrices §1.1 (second Check) | open head | yes | masses ≥ 0 (a) |
| §0.20 (the unit) | DeligneWeightsAndPurity 0.5 | main | yes | (ii) is the case of a countable field, M = ℂ, κ = 𝔠 of (vi); (iii) gives #ℚ̄_p = 𝔠; the link's anchor is that of the heading of §0.5 |

### Output of the checks

    depcheck: 140 roadmaps, 699 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
    sections: 0 finding(s) against 0bcc2d27749b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Every supplier is on main (DeligneWeightsAndPurity) or earlier than GlobalAndLocalRegisters in the merge order (PressureLawsAndTaggedPackets, the four parts of HyperfiniteLengthCategories used, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPrices, RestrictionSpacesOfStations); BooleanCircuitsAndBitArithmetic is compared only.

## Verified sound

- Declarations read: 3 of 3 in `Suggested.lean` (74 lines); no `variable`, `set_option`, `lemma`, sorry'd data or placeholder; one Mathlib import, which exists at the pin; every Lean name is in the README and every backticked name of the roadmap's own is declared.
- Targets read: all 15 sections (1.1–5.15) with their clauses, routes and 51 Checks, the Conventions, the section on the manuscript, the consumers, scope and contract sections (688 lines), and the added unit with its record in `additions.json`.
- Checks tested: 51 of the README and 4 of the unit; none false, none vacuous.
- Library declarations checked at the pins: the 22 Mathlib names of the Needs lines of 1.1 and 1.4, each in the file the contracts give; the 10 `LinearMap` definitions; the 9 Tau Ceti declarations of the contracts, with their namespaces and hypotheses (`TauCeti.IsAlgClosed.exists_ringEquiv_extend` for a countable ring and uncountable fields, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` over a perfect field); the 9 further Mathlib names of the unit. No declaration of the pins states #ℂ_p = 𝔠 or the bound #Y ≤ (#D)^ℵ₀.
- Locators verified: 24 into OAI26TSF, each at its printed page (pp. 130, 273, 277–283, 290, 292; among them OAI26TSF lines 6434, 13619, 13840–13863, 13886, 13912–13929, 13949–13993, 14020–14031, 14078, 14093, 14471, 14571–14577); ECD Remark 4.3 (ECD line 818, p. 20); Stacks Tags 09GU, 09GV, 030F, 030M (Stacks lines 525, 540, 1619, 1758). In OAI26lib, eight files read at commit 25d68c0 and compared field by field: Frame, Input, Good, Voice, Mill, Plant, Delivery (EllipticRank/FQ) and Low/Compiler, against 1.2(a), 1.3, 2.5, 2.6, 3.10, 4.12, 5.13, 5.14 and 5.15(a), (d). They agree.
- Sibling citations checked: 100 rows above, against 10 roadmaps; the translation table of the Conventions agrees with the headings of each supplier. Comparisons: PerfectoidSpaces §P6.2 and BelyiMaps §10.5 on main, and the Conventions (selectors) and §§1.2, 1.3 and 3.4 of BooleanCircuitsAndBitArithmetic at its open head, say what the README says of them. The later parts of the family, SimultaneousNearMinimizers (whose filed text says that it proves ready), InterpolationAtRetainedPlaces, VerticalFluxReduction, ExtractionOfGaussianFlags, RestrictionToSynchronizedIntervals, EllipticCurveEnvironments and LocalDifferentsThroughEmbeddings (whose filed texts cite the clauses (v)–(vii)) have folders on the board; TateShafarevichFiniteness is on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are in the merge order.
- The addition: the unit stands after `### 0.19.` at the end of Layer DWP.0 in that unit's form (heading, `#### Checks`, a needs line, a sources line); it has no gap wording, no record line and no HTML comment; its sources carry locators that the README gives; the supplier's README mentions 0.20 only after another roadmap's name; the plan's one entry has its record.
- Ownership: no roadmap on main or open, and no pinned library, states a level-of-cardinality predicate, price readers, depth completeness, compilers or the delivery class; no shared fully qualified Lean name.
- Policy: the pull request changes only the package folder; no process words, pull-request numbers or machine paths in the README, the Lean file or the unit.
- Filed text: 17 sections compared (the preamble and §§1–16 of board issue 41566); departures: none. (§1's additions (v)–(vii) are carried as the unit, with (v) stated for first-countable Hausdorff spaces and the filed metric case beside it; the filed headline of §15, the construction of a delivery, is carried as the citation of GlobalAndLocalRegistersPartV, as the filed text routes it; the filed §16 is the section "Relation to the manuscript"; 1.1(d)–(f) and 2.6(e) are additions beside the filed clauses.)

## Not verifiable

- The four parts of HyperfiniteLengthCategories and RestrictionSpacesOfStations were read as their accepted designs on the board; if their packages renumber a clause, the rows marked "board design" need a second look.
- OAI26lib: of the 24 files the Locators lines name, 8 were read; FQ/Chute.lean could not be fetched in this pass (the host answered with an error), and ShelfSpace, GhostSpace, Qualified, Narrow, Countable, Digest, Reader, Bounded, Carrier, Ops, Wire, IndexLaw, Ore, Commands and XTR/Iter were not opened. For them the statuses T1 rest on the filed text and on the round 1 comparison.
- No Lean was run.

## Source issues

- **Gap** in Stacks at Lemma 27.3 of the chapter Fields (Tag 030M): the source says the purely inseparable subextension is the fixed field of the automorphism group and omits the details; it should be supplied with the argument that this fixed field is purely inseparable with the extension Galois over it; affects nothing.

## For the human reviewers

- Licence: the README restates the library's structures field by field (Mill, Plant, Compiler, Catalog, Cold, Hot, Pairing, Input, Frame; OAI26lib, EllipticRank/FQ and Low), under other names. The repository is Apache-2.0; the files carry no copyright line.
- Licence: the summary of Theorem 10.14 in "Relation to the manuscript" gives the theorem's assertions in the theorem's order, in other words and shortened (OAI26TSF lines 13949–13962); the source is Apache-2.0.
- Not tested: 16 of the 24 library files the README cites were not read in this pass (listed under "Not verifiable"); OAI26lib carries the most locators.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6aa3ff5b6cdfb3dce303e3393892eb735b5e5cf0", "job": "RT-GlobalAndLocalRegisters~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
