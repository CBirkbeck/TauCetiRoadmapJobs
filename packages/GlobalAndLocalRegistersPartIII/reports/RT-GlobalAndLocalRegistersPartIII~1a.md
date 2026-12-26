<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46352#issuecomment-8091509025 -->
Red team round 1 pass a (claude) of 022ee40

Verdict: accepted

**Source independence:** 23 passages compared with 2 sources (14 with OAI26TSF, 9 with OAI26lib), none shared beyond phrases the mathematics forces (longest common run six words, in the definition of the entropy at depth one); largest share OAI26lib, 18 of 25 section-level locators; contents compared with OAI26lib (the files of its folder FQ/Press) and with OAI26TSF Section 10.2: the sixteen sections correspond one to one to the seventeen library files (Project and Marginal together in 2.8), in an order the needs lines force, the four layers are the README's own, and the division into sections is that of the filed text; reported to the human reviewers.

**Research link:** Layers 1–4 restate the price calculus that the formal library of OpenAI (2026) builds toward Theorem 10.14 of the manuscript on Tate–Shafarevich groups (OpenAI, 2026, Section 10.2), which that collection uses for finiteness of Ш, rank and order of vanishing, and zeros of elliptic L-functions; rests on the README's Summary and on OAI26TSF Section 10.2, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, the headlines being carried by the OpenAI collection's Lean folder FQ/Press (all 17 files opened, statements matched); OAI26TSF is an unrefereed preprint; field: mathematics; the sources' author does not match the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and three format notes, none blocking. Every statement of the README was recomputed on degenerate and boundary instances (table below), every supplier citation of every `*Needs:*` line was opened and compared (table below), the manuscript's locators were read at their pages, and the seventeen library files were opened and their declaration lists matched against the Locators lines. `Suggested.lean` declares nothing, and its docstring names each headline with the carriers it lacks; I agree that none is statable at the pins.

Source independence: 23 passages compared with 2 sources (14 with OAI26TSF, 9 with OAI26lib), none shared beyond phrases the mathematics forces (longest common run six words, in the definition of the entropy at depth one); largest share OAI26lib, 18 of 25 section-level locators; contents compared with OAI26lib (the files of its folder FQ/Press) and with OAI26TSF Section 10.2: the sixteen sections correspond one to one to the seventeen library files (Project and Marginal together in 2.8), in an order the needs lines force, the four layers are the README's own, and the division into sections is that of the filed text; reported to the human reviewers.

Research link: Layers 1–4 restate the price calculus that the formal library of OpenAI (2026) builds toward Theorem 10.14 of the manuscript on Tate–Shafarevich groups (OpenAI, 2026, Section 10.2), which that collection uses for finiteness of Ш, rank and order of vanishing, and zeros of elliptic L-functions; rests on the README's Summary and on OAI26TSF Section 10.2, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, the headlines being carried by the OpenAI collection's Lean folder FQ/Press (all 17 files opened, statements matched); OAI26TSF is an unrefereed preprint; field: mathematics; the sources' author does not match the pull request's author.

## C01 — Two Checks use a section that their `*Needs:*` line does not list

A reader who builds 1.3 or 4.15 from its needs line alone cannot evaluate these two Checks. The second Check of 1.3 ("Auxiliary slots are excluded", line 124) rests on SimultaneousFeasibilityOfPrices §1.2(c), the description of the slots of the token catalog as keys or auxiliaries, while the needs line of 1.3 (line 115) lists SimultaneousFeasibilityOfPrices §§1.3 and 1.7 only. The first Check of 4.15 ("(d) is sharp", line 466) computes gross_ω(t) = rate_ω(x) from 2.7(b), the fare of an injective tap, while the needs line of 4.15 (line 458) does not list 2.7. Both statements are true and both sections exist; no cycle arises (2.7 does not need 4.15). Would add "SimultaneousFeasibilityOfPrices §1.2 (for the second Check only)" to the needs line of 1.3 and "§2.7 (for the first Check only)" to that of 4.15, and the same words to the two Dependencies paragraphs.

## C02 — The admissible links are attributed to KirbyCalculus, which says they are outside it

In "Words with other meanings" (line 49) the README says that a link "is not one of the admissible links of KirbyCalculus". KirbyCalculus, in its scope section (`TauCetiRoadmap/KirbyCalculus/README.md`, the sentence on Habiro–Widmer), says that the admissible links of Habiro–Widmer are outside that roadmap; it defines no such object, so a reader who follows the pointer finds no definition. Would write "the admissible framed links of Habiro–Widmer, which KirbyCalculus names as outside its scope", or drop the clause.

## N01 — The citations of the HyperfiniteLengthCategories family carry no section sign

On every `*Needs:*` line and in every Dependencies paragraph the three parts of that family are cited as `HyperfiniteLengthCategoriesPartII 2.6`, without `§`, while the other roadmaps are cited with it. The family exists only as accepted texts on the board, so no tool resolves these citations; I resolved each by hand (table below). Each id has its roadmap's full name directly before it and the section check reads none of them as a section of this roadmap (it reports no cycle), so no edge is false. When the family reaches the roadmap repository, write them with the sign, as the Conventions table already does.

## N02 — The Lean docstring counts five headline theorems, the Summary lists four

The Summary's bullet "Entropy" holds both the bounds on h and subadditivity, which the docstring of `Suggested.lean` lists as two items. One count in both places would let a reader match them.

## N03 — "private lemma" for declarations the library writes as private theorems

The Locators lines of 2.5, 2.8 and 4.15 call span, local_pair, local_many and give "private lemmas"; the library declares each as a private theorem (OAI26lib FP/Fare.lean, FP/Marginal.lean, FP/Tempo.lean). "A private declaration" would be exact.

## Declarations of `Suggested.lean`

| declaration | section, variables, instances | README target | result |
| --- | --- | --- | --- |
| none | the file holds a module docstring and an empty namespace `TauCetiRoadmap.GlobalAndLocalRegistersPartIII`; one import, `Mathlib.Algebra.Group.Hom.Defs`; no `variable`, no `set_option`, no `sorry` | the five headlines of the docstring are 2.7(b), 2.8(d)–(e), 4.15(b) and (d), 4.16(a), 4.16(d)–(e) | each needs tests with depths and the order on them, tables on queries with LocalCore, and (all but 2.8(e)) the internal universe with a residue field and an observer; I searched the pinned Mathlib and Tau Ceti for these objects and found none, so none is statable without re-encoding other roadmaps' definitions; nothing is stated in their place |

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| (S1) every moderate x has abs x < M and x/M tiny | x = v(G)^n; k = 0 | 1 ≺_v(G) Γ unfolds to Γ > v(G)^m for all m (the relation is "abs x ≤ s^n·abs y for some n", negated), Γ ≤ Γ^64 ≤ M, so abs x·v(G)^k < M; at k = 0, abs x < M | holds | none |
| (S3) depth ≼ A gives depth < J | depth = 2A; depth = J | abs(2A) ≤ 2^1·A and J > 2A from A ≺ J; J ≼ A contradicts A ≺ J | holds | none |
| (R1) additive t, t∘φ ≤ S and t∘ψ ≤ S give t∘(φ ± ψ) ≤ S | φ = 0; the trivial group; A = ℤ/3 with t = ex(1, id) | at φ = 0: t∘(−ψ) ≤ t∘0 + t∘ψ ≤ S, a constant pull-back being below every test; trivial group: all tests of constant maps | holds | none |
| (R2) u bounded by B, S determines k at depth B, then u∘k ≤ S | a probe read at depth d < B; d = B | agreement on exact reads of S at depths ≥ d implies agreement at depths ≥ B, so the same k; Can contains every read determined at its own depth, probe or exact | holds | none |
| twist(f)(a, b) = b − f(a) | ℤ/3, f = id, (1, 2) | 2 − 1 = 1; the other sign gives −1 = 2 | as stated | none |
| 1.1(c) scaling and constants | a = 0; a = M | a = 0: reads 0; a = M: eval is M, not moderate, res M = 0 by the junk value of res, so the constant M reads nothing | the hypothesis "moderate" is needed and present | none |
| 1.1(d) sums | two-point I, readers 1 and 2; empty I | sum reader 3, res 3 = res 1 + res 2; empty sum 0 | holds | none |
| 1.1 Check, On(false) | any needed ticket | a world with Done(t, w) exists by the supplier's 2.6(b), which uses an eye; the section fixes one | holds | none |
| 1.2 active implies good; soundness of ⊔, Π | empty stage; depth 2A; depth J | empty index type has cardinality 0, no slot to test; 2A < J; J not ≼ A | holds | none |
| 1.3 a sound stage has a window on a ticket | empty stage; a stage with an auxiliary slot | empty: the empty menu, Prices at every good world; aux(a) is no key, so not awake and no menu member has it as key; card idx ≤ M ≤ M^5 | holds | none |
| 1.4(a) 0 ≤ rate ≤ size | volume 0; a world outside the window | res 0 = 0 so rate 0; outside the window the lower bound still holds: Clamp(·, 0) and Blanket give the value 0 at starts 0 and no test, then Invariant | holds | none |
| 2.5(a) abs(fare(v, step a) − a·Σrate) ≤ abs a·err | a = 0; err = 0; a = ±1, ±3 on the table equal to −1 on one-slot contexts and 0 elsewhere, c of two slots, err = 2 | a = 0: 0 ≤ 0; err = 0: equality; on the test table rates are −1, fare is 0, and abs(0 + 2a) = 2·abs a: equality for every a; LocalCore and Local(p, c, 2) hold there (0 ≤ 2 − s₁ − s₂ for abs s_i ≤ 1) | holds, sharp | none |
| 2.5(b)–(c) fares of steps, good reels | a = 0, a = −1; hot and cold | res(0)·rate = 0; step(−1) has fare −rate; the bound abs a/M is tiny by (S1) at every mode | holds | none |
| 2.6 records add, compare, stitch | y = step(d, v, 0); q = the cold zero step | a + 0; a ≤ b + 0; the defect 1/M of Adds is tiny | holds | none |
| 2.7(b) entropy | constant f; injective f; depth 0; a = −1; one slot | 0; rate(c); every tap at depth 0 has fare 0 (reveals(0) determines every map at depth 0); res(max(−1, 0))·rate = 0; h(id) = rate(s) | holds; the clause "fare(tap(f, v, a)) ≤ res(a)·h(f)" is under a ≥ 0, where at a = −1 it would read 0 ≤ −rate | none |
| 2.7(b) gap, a ≤ b moderate | (0, 1); (−1, 0) and (−1, 1) with f injective | 0 − 0 ≤ h − fare(tap at 1); −rate − 0 ≤ 0 − 0; −rate − 0 ≤ rate − rate | holds | none |
| 2.8(c) marginals | (a, b) ↦ y(b) on c ⊔ d | marginal to y along the second projection; Same as one(y) ⊔ the zero reel, value h(y) + 0 | holds | none |
| 2.8(d)–(e) subadditivity | empty family; y = z = x; constant x; the table of the 2.5 Check at a one-slot context | empty family forces x constant and gives ≤ 0, with ≥ 0 from y = z = x, so 0; h ≤ 2h; on the test table LocalCore fails at one-slot contexts (value −1 at starts 0, test 0), so its negative rates do not contradict ent ≥ 0 | holds | none |
| 3.9 variable; additivity of the dawn test | ℤ/4 with digits, starts s₁, s₂; s₁ = s₂; identity coding with zero starts | additive exactly when s₁ ≥ s₂: at s₁ < s₂ the pairs (1, 1) and (0, 1) agree on the reads at depths ≥ s₂ while 1 − 1 = 0 and 0 − 1 = 3 have high digits 0 and 1; peel(1 + 1) = (0, 1) but peel 1 + peel 1 = (0, 0), so peel is not additive | holds; the Check separates the definition from "any coding" | none |
| 3.10(a)–(d) stitchings | (a) with one slot and start −H; (b) at d = 0; (c) with B ≤ d − H; (d) with max(K, B) − d ≤ −H | (a) only read at depth −H < H, so ex(H, id) fails; (b) reduces to stitching with the zero tape; (c) t∘(0, code₂) ≤ S since S reads the symbols of late(y, d) at depth d − H ≥ B, then (R1); (d) depths: (u shifted by −d) is bounded by max(K, B) − d ≤ −H, where the first scene reads the symbols of x | hold; d ≥ 0 in (b) is used (ex(d, pr₂) ≥ ex(0, pr₂)) | none |
| 3.11 ready beds | late(x, Γ); the empty stage | starts s + Γ not moderate; no start to test | holds | none |
| 3.12 admissible links | f = 0; f∘g with g a face; pair(f, g); a bed with empty stage and group ℤ | mix(0) = code_y∘snd, injective in b, h = rate(y): equality; mix(f∘g) = mix(f)∘(g′ × id); h(mix f) ≤ rate(y) + rate(w); with the bound rate(x ⊔ y) every timely link would pass | holds | none |
| 3.13 flat beds | the empty product; x ⊔ y | empty stage, every read constant, 0 ≤ 0; identity of x ⊔ y = pair(fst, snd) with faces into flat beds | holds | none |
| 4.14 prices | t = 0; t ⊠ 0 | price 0; price(t) + 0; price ≥ 0 from 0 ≤ t | holds | none |
| 4.15(b) gross(late(t, d)) = gross(t) + res(d)·rate | starts 0, t = ex(0, id), d = 1 and d = −1 | play of the late test has scene equivalent to step(d): fare res(d)·rate, and gross(t) = 0: both signs agree with 2.5(b) | holds | none |
| 4.15(d) price(t) ≤ price(u) + res(d)·rate | u = ex(0, id), t = ex(1, id), d = 1; d = Γ; d = 0 | rate ≤ 0 + rate, equality; at d = Γ the junk value res Γ = 0 would give rate ≤ 0; d = 0 is monotonicity | holds; "moderate" is needed and present | none |
| 4.16(a) deletion | t = 0; u = 0; x with the empty stage | price(u) ≤ price(u∘snd) = price(u); (b); left term 0 | holds | none |
| 4.16(c) price(t∘twist f) ≤ price(t) | f = 0; sign of res(d) | twist 0 = snd, both sides price(t); res(d) ≥ 0 for d ≥ 0, multiplied by h(mix f) − rate(y) ≤ 0 | holds | none |
| 4.16(d) substitution | f = 0 | t∘0 and 0 each below the other, 0 ≤ price(t); (t∘twist f)∘ι₁ = t∘(−f) and t∘f ≤ t∘(−f) by (R1) | holds | none |
| 4.16(e) f − g + k | g = k; g = 0; the composite | (d) for f; price(t∘(f + k)) ≤ price(t); with s = pair(pair(k, g), pair(0, f)), b∘s = t((f − g) − (0 − k)) = t(f − g + k) | holds | none |
| Comparisons of 2.8 and 4.16 | the two statements of the section on products of independent labels in groups, additive form | first statement with W trivial, X ↦ −Y, Z ↦ f(X): H(Y) + H(ψ f X) ≤ H(Y − f X) + H(ψ Y); second with B trivial, X ↦ −f(X): H(ψ(Y − f X)) + H(Y) ≤ H(ψ Y) + H(Y − f X); submodularity at disjoint S, T is subadditivity | as stated | none |

## Supplier citations of the `*Needs:*` lines

Every row was opened at the text named in the third column and the clause used was read. The citations of the HyperfiniteLengthCategories family are written without a sign in the README and are quoted so.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §2.5 | yes, open roadmap, head 7c69287 | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; (b) 0 ≤ Γ ≤ M |
| 1.1 | GlobalAndLocalRegisters §2.6 | yes, open roadmap, head 7c69287 | yes | needed, Done, the ticket of the empty menu needed; (b) a world with Done(t, w); (c) the evaluation rule, for an eye |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, board design (accepted), not yet in the content repository | yes | transfer of propositions and the quotation ★ |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes, board design (accepted), not yet in the content repository | yes | spaces, laws, plots, legal elements |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design (accepted), not yet in the content repository | yes | (a) ≼_g, ≺_g, ≤ₐ_g, =ₐ_g; (b) their laws |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design (accepted), not yet in the content repository | yes | (b) scales with v(G) ≥ 2; (d) moderate and tiny with closure |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (accepted), not yet in the content repository | yes | (a) R_G, val, x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, res(−x) = −res x for all x |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design (accepted), not yet in the content repository | yes | (a)–(b) legal residue families and lifts; (d) small types |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes, board design (accepted), not yet in the content repository | yes | (a)–(b) internal finite-support measures, count; (c) slim |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.11 | yes, board design (accepted), not yet in the content repository | yes | (a) moderate mass, (c) ∫ᴿ, (d) approximation for slim μ of moderate mass |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design (accepted), not yet in the content repository | yes | (a) small types, count slim of moderate mass; (b) residue sums, monotone |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.1 | yes, board design (accepted), not yet in the content repository | yes | (a)–(b) worlds, readers, Read |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.2 | yes, board design (accepted), not yet in the content repository | yes | (a) observers with a fullness, (d) ready |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.4 | yes, board design (accepted), not yet in the content repository | yes | (a) eval legal, (b) linear with eval(const) = const, (c) bounded readers, (e) blends against slim μ |
| 1.2 | GlobalAndLocalRegisters §2.5 | yes, open roadmap, head 7c69287 | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; (b) 0 ≤ Γ ≤ M |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes, open roadmap, head a3ca37f | yes | (c) slot lists, contexts, reveals; (d) clocks, queries, tables, ent_p, rate_p; (e) catalogs, slots key(k) and aux(a) |
| 1.2 | SimultaneousFeasibilityOfPrices §1.2 | yes, open roadmap, head a3ca37f | yes | tokens with depth, Fits_m, vol; (c) the token catalog |
| 1.2 | SimultaneousFeasibilityOfPrices §1.7 | yes, open roadmap, head a3ca37f | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices with Local(p, c, 1/M) and rkey ≤ vol; (g) joints, Adds; (h) tickets, Holds |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, board design (accepted), not yet in the content repository | yes | transfer of propositions and the quotation ★ |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes, board design (accepted), not yet in the content repository | yes | internal maps, predicates, internal finiteness |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design (accepted), not yet in the content repository | yes | (a) ≼_g, ≺_g, ≤ₐ_g, =ₐ_g; (b) their laws |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design (accepted), not yet in the content repository | yes | (b) scales with v(G) ≥ 2; (d) moderate and tiny with closure |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design (accepted), not yet in the content repository | yes | (a)–(b) legal residue families and lifts; (d) small types |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design (accepted), not yet in the content repository | yes | (a) small types, count slim of moderate mass; (b) residue sums, monotone |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes, open roadmap, head 7c69287 | yes | requested tickets (menu tickets always), price readers with Blanket and Cap at every world, (b) quotes bounded independently of the world, (c) frames and good worlds |
| 1.3 | GlobalAndLocalRegisters §2.5 | yes, open roadmap, head 7c69287 | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; (b) 0 ≤ Γ ≤ M |
| 1.3 | GlobalAndLocalRegisters §2.6 | yes, open roadmap, head 7c69287 | yes | needed, Done, the ticket of the empty menu needed; (b) a world with Done(t, w); (c) the evaluation rule, for an eye |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 | yes, open roadmap, head a3ca37f | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) for starts with |s_i| ≤ 1 |
| 1.3 | SimultaneousFeasibilityOfPrices §1.7 | yes, open roadmap, head a3ca37f | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices with Local(p, c, 1/M) and rkey ≤ vol; (g) joints, Adds; (h) tickets, Holds |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, board design (accepted), not yet in the content repository | yes | transfer of propositions and the quotation ★ |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design (accepted), not yet in the content repository | yes | (a) ≼_g, ≺_g, ≤ₐ_g, =ₐ_g; (b) their laws |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design (accepted), not yet in the content repository | yes | (b) scales with v(G) ≥ 2; (d) moderate and tiny with closure |
| 1.4 | GlobalAndLocalRegisters §1.3 | yes, open roadmap, head 7c69287 | yes | requested tickets (menu tickets always), price readers with Blanket and Cap at every world, (b) quotes bounded independently of the world, (c) frames and good worlds |
| 1.4 | SimultaneousFeasibilityOfPrices §1.1 | yes, open roadmap, head a3ca37f | yes | (c) slot lists, contexts, reveals; (d) clocks, queries, tables, ent_p, rate_p; (e) catalogs, slots key(k) and aux(a) |
| 1.4 | SimultaneousFeasibilityOfPrices §1.3 | yes, open roadmap, head a3ca37f | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) for starts with |s_i| ≤ 1 |
| 1.4 | SimultaneousFeasibilityOfPrices §1.7 | yes, open roadmap, head a3ca37f | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices with Local(p, c, 1/M) and rkey ≤ vol; (g) joints, Adds; (h) tickets, Holds |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (accepted), not yet in the content repository | yes | (a) R_G, val, x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, res(−x) = −res x for all x |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design (accepted), not yet in the content repository | yes | (a) small types, count slim of moderate mass; (b) residue sums, monotone |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.4 | yes, board design (accepted), not yet in the content repository | yes | (a) eval legal, (b) linear with eval(const) = const, (c) bounded readers, (e) blends against slim μ |
| 2.5 | GlobalAndLocalRegisters §1.2 | yes, open roadmap, head 7c69287 | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v), every label at the cold mode |
| 2.5 | GlobalAndLocalRegisters §1.3 | yes, open roadmap, head 7c69287 | yes | requested tickets (menu tickets always), price readers with Blanket and Cap at every world, (b) quotes bounded independently of the world, (c) frames and good worlds |
| 2.5 | GlobalAndLocalRegisters §2.5 | yes, open roadmap, head 7c69287 | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; (b) 0 ≤ Γ ≤ M |
| 2.5 | SimultaneousFeasibilityOfPrices §1.3 | yes, open roadmap, head a3ca37f | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) for starts with |s_i| ≤ 1 |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | yes, open roadmap, head a3ca37f | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices with Local(p, c, 1/M) and rkey ≤ vol; (g) joints, Adds; (h) tickets, Holds |
| 2.5 | SimultaneousFeasibilityOfPrices §2.10 | yes, open roadmap, head a3ca37f | yes | (a) tapes, scenes, step, tap; (b) order and clamps; (c) stitching facts; (d) fare laws under LocalCore and Invariant; (f) clamps of taps |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design (accepted), not yet in the content repository | yes | (a) ≼_g, ≺_g, ≤ₐ_g, =ₐ_g; (b) their laws |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design (accepted), not yet in the content repository | yes | (b) scales with v(G) ≥ 2; (d) moderate and tiny with closure |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (accepted), not yet in the content repository | yes | (a) R_G, val, x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, res(−x) = −res x for all x |
| 2.6 | GlobalAndLocalRegisters §1.2 | yes, open roadmap, head 7c69287 | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v), every label at the cold mode |
| 2.6 | GlobalAndLocalRegisters §1.3 | yes, open roadmap, head 7c69287 | yes | requested tickets (menu tickets always), price readers with Blanket and Cap at every world, (b) quotes bounded independently of the world, (c) frames and good worlds |
| 2.6 | GlobalAndLocalRegisters §2.5 | yes, open roadmap, head 7c69287 | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; (b) 0 ≤ Γ ≤ M |
| 2.6 | GlobalAndLocalRegisters §2.6 | yes, open roadmap, head 7c69287 | yes | needed, Done, the ticket of the empty menu needed; (b) a world with Done(t, w); (c) the evaluation rule, for an eye |
| 2.6 | SimultaneousFeasibilityOfPrices §1.4 | yes, open roadmap, head a3ca37f | yes | (a) blocks, cost, ⊔ and Π of blocks |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | yes, open roadmap, head a3ca37f | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices with Local(p, c, 1/M) and rkey ≤ vol; (g) joints, Adds; (h) tickets, Holds |
| 2.6 | SimultaneousFeasibilityOfPrices §2.9 | yes, open roadmap, head a3ca37f | yes | (b) Same and equal costs under Invariant, (c) piles, (d) taps along reindexings and through a factor |
| 2.6 | SimultaneousFeasibilityOfPrices §2.10 | yes, open roadmap, head a3ca37f | yes | (a) tapes, scenes, step, tap; (b) order and clamps; (c) stitching facts; (d) fare laws under LocalCore and Invariant; (f) clamps of taps |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design (accepted), not yet in the content repository | yes | (a) ≼_g, ≺_g, ≤ₐ_g, =ₐ_g; (b) their laws |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design (accepted), not yet in the content repository | yes | (b) scales with v(G) ≥ 2; (d) moderate and tiny with closure |
| 2.7 | GlobalAndLocalRegisters §1.2 | yes, open roadmap, head 7c69287 | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v), every label at the cold mode |
| 2.7 | SimultaneousFeasibilityOfPrices §1.21 | yes, open roadmap, head a3ca37f | yes | stitching, (a)–(f) with (f) the left rule; second test at any ports |
| 2.7 | SimultaneousFeasibilityOfPrices §2.10 | yes, open roadmap, head a3ca37f | yes | (a) tapes, scenes, step, tap; (b) order and clamps; (c) stitching facts; (d) fare laws under LocalCore and Invariant; (f) clamps of taps |
| 2.7 | ActivationOfProjectedProducts §2.3 | yes, open roadmap, head ecc04ee | yes | (d) stitching for tests on any type at any ports; passage to larger X, Y, smaller T, pull-backs, shifts, sums |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (accepted), not yet in the content repository | yes | (a) R_G, val, x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, res(−x) = −res x for all x |
| 2.8 | SimultaneousFeasibilityOfPrices §1.1 | yes, open roadmap, head a3ca37f | yes | (c) slot lists, contexts, reveals; (d) clocks, queries, tables, ent_p, rate_p; (e) catalogs, slots key(k) and aux(a) |
| 2.8 | SimultaneousFeasibilityOfPrices §1.3 | yes, open roadmap, head a3ca37f | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) for starts with |s_i| ≤ 1 |
| 2.8 | SimultaneousFeasibilityOfPrices §1.21 | yes, open roadmap, head a3ca37f | yes | stitching, (a)–(f) with (f) the left rule; second test at any ports |
| 2.8 | SimultaneousFeasibilityOfPrices §2.9 | yes, open roadmap, head a3ca37f | yes | (b) Same and equal costs under Invariant, (c) piles, (d) taps along reindexings and through a factor |
| 2.8 | SimultaneousFeasibilityOfPrices §2.10 | yes, open roadmap, head a3ca37f | yes | (a) tapes, scenes, step, tap; (b) order and clamps; (c) stitching facts; (d) fare laws under LocalCore and Invariant; (f) clamps of taps |
| 2.8 | ActivationOfProjectedProducts §2.3 | yes, open roadmap, head ecc04ee | yes | (d) stitching for tests on any type at any ports; passage to larger X, Y, smaller T, pull-backs, shifts, sums |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 2.8 | HyperfiniteLengthCategories 4.9 | yes, board design (accepted), not yet in the content repository | yes | spaces, laws, plots, legal elements |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design (accepted), not yet in the content repository | yes | (a) small types, count slim of moderate mass; (b) residue sums, monotone |
| 3.9 | SimultaneousFeasibilityOfPrices §1.1 | yes, open roadmap, head a3ca37f | yes | (c) slot lists, contexts, reveals; (d) clocks, queries, tables, ent_p, rate_p; (e) catalogs, slots key(k) and aux(a) |
| 3.9 | SimultaneousFeasibilityOfPrices §2.10 | yes, open roadmap, head a3ca37f | yes | (a) tapes, scenes, step, tap; (b) order and clamps; (c) stitching facts; (d) fare laws under LocalCore and Invariant; (f) clamps of taps |
| 3.9 | PressureLawsAndTaggedPackets §1.6 | yes, open roadmap, head 4300cfd | yes | ports, reads, tests, pull-back, shift, determines, Can, ≤ |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 3.10 | SimultaneousFeasibilityOfPrices §1.21 | yes, open roadmap, head a3ca37f | yes | stitching, (a)–(f) with (f) the left rule; second test at any ports |
| 3.10 | SimultaneousFeasibilityOfPrices §2.10 | yes, open roadmap, head a3ca37f | yes | (a) tapes, scenes, step, tap; (b) order and clamps; (c) stitching facts; (d) fare laws under LocalCore and Invariant; (f) clamps of taps |
| 3.10 | ActivationOfProjectedProducts §2.3 | yes, open roadmap, head ecc04ee | yes | (d) stitching for tests on any type at any ports; passage to larger X, Y, smaller T, pull-backs, shifts, sums |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | yes, open roadmap, head 4300cfd | yes | ports, reads, tests, pull-back, shift, determines, Can, ≤ |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 3.11 | HyperfiniteLengthCategories 2.5 | yes, board design (accepted), not yet in the content repository | yes | transfer of propositions and the quotation ★ |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design (accepted), not yet in the content repository | yes | (b) scales with v(G) ≥ 2; (d) moderate and tiny with closure |
| 3.11 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design (accepted), not yet in the content repository | yes | (c) a legal family of moderate values has a moderate bound |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design (accepted), not yet in the content repository | yes | (a) small types, count slim of moderate mass; (b) residue sums, monotone |
| 3.12 | PressureLawsAndTaggedPackets §1.6 | yes, open roadmap, head 4300cfd | yes | ports, reads, tests, pull-back, shift, determines, Can, ≤ |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design (accepted), not yet in the content repository | yes | (a) small types, count slim of moderate mass; (b) residue sums, monotone |
| 4.14 | GlobalAndLocalRegisters §1.2 | yes, open roadmap, head 7c69287 | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v), every label at the cold mode |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 4.15 | GlobalAndLocalRegisters §1.2 | yes, open roadmap, head 7c69287 | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v), every label at the cold mode |
| 4.15 | SimultaneousFeasibilityOfPrices §1.3 | yes, open roadmap, head a3ca37f | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) for starts with |s_i| ≤ 1 |
| 4.15 | SimultaneousFeasibilityOfPrices §1.21 | yes, open roadmap, head a3ca37f | yes | stitching, (a)–(f) with (f) the left rule; second test at any ports |
| 4.15 | SimultaneousFeasibilityOfPrices §2.10 | yes, open roadmap, head a3ca37f | yes | (a) tapes, scenes, step, tap; (b) order and clamps; (c) stitching facts; (d) fare laws under LocalCore and Invariant; (f) clamps of taps |
| 4.15 | ActivationOfProjectedProducts §2.3 | yes, open roadmap, head ecc04ee | yes | (d) stitching for tests on any type at any ports; passage to larger X, Y, smaller T, pull-backs, shifts, sums |
| 4.15 | PressureLawsAndTaggedPackets §1.6 | yes, open roadmap, head 4300cfd | yes | ports, reads, tests, pull-back, shift, determines, Can, ≤ |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 4.15 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (accepted), not yet in the content repository | yes | (a) R_G, val, x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, res(−x) = −res x for all x |
| 4.16 | SimultaneousFeasibilityOfPrices §1.3 | yes, open roadmap, head a3ca37f | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) for starts with |s_i| ≤ 1 |
| 4.16 | SimultaneousFeasibilityOfPrices §2.10 | yes, open roadmap, head a3ca37f | yes | (a) tapes, scenes, step, tap; (b) order and clamps; (c) stitching facts; (d) fare laws under LocalCore and Invariant; (f) clamps of taps |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open roadmap, head 9924448 | yes | bounded, shifted, additive tests; clause (o), with 0 and ex(d, id) additive and T ≤ T shifted by x ≥ 0 |
| 4.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design (accepted), not yet in the content repository | yes | (b) scales with v(G) ≥ 2; (d) moderate and tiny with closure |
| 4.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (accepted), not yet in the content repository | yes | (a) R_G, val, x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, res(−x) = −res x for all x |

The direction of supply:

    depcheck: 154 roadmaps, 802 edges, 0 problem(s)

The needs of the sections:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (at 7c69287); SimultaneousFeasibilityOfPrices (at a3ca37f); PressureLawsAndTaggedPacketsPartIV (at 9924448); ActivationOfProjectedProducts (at ecc04ee); PressureLawsAndTaggedPackets (at 4300cfd)
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- README: all 598 lines read; 16 sections, 16 `*Needs:*` lines, 4 Dependencies paragraphs, 3 scale inequalities, 2 rules for additive tests, 5 conventions with witnesses. `Suggested.lean`: all 53 lines read; 0 declarations, no `sorry`, no `set_option`, no `lemma`; the docstring names each headline and what it lacks.
- Truth: 31 rows of the adversarial table, each with computed values; no statement failed. 44 Checks evaluated against the statements of their sections; none is false, none holds for a wrong object in place of the right one (the Check of 3.9 separates additive from non-additive starts; that of 3.12 separates the bound by the rate of the target from the bound by the rate of x ⊔ y; that of 4.15 shows the bound attained and the hypothesis "moderate" needed).
- Supplier citations: 106 citations on the needs lines, all found and all stating what is used. Read at the open heads: GlobalAndLocalRegisters (Conventions, 1.2, 1.3, 2.5, 2.6, and 3.9, 3.10 for the comparisons), SimultaneousFeasibilityOfPrices (1.1, 1.2, 1.21, 1.3, 1.4, 1.5, 1.7, 2.9, 2.10, and 5.18, 5.19 for the comparisons), ActivationOfProjectedProducts 2.3(d), PressureLawsAndTaggedPackets 1.6, PressureLawsAndTaggedPacketsPartIV 1.1, PressureLawsAndTaggedPacketsPartV 1.2(c) with the section it adds to EntropyAndSourceCoding; on main: EntropyAndSourceCoding 1.1; at the board's accepted texts: HyperfiniteLengthCategories 2.5, 3.6, 4.9, HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.12, HyperfiniteLengthCategoriesPartV 1.1, 1.2, 1.4. The two translation tables of the Conventions agree with the suppliers' own numbering in every row.
- Pinned declarations: `Finset.induction_on` (Mathlib/Data/Finset/Insert.lean), `AddCommGroup`, `AddMonoidHom`, `Function.LeftInverse` exist at the pin.
- Direction: no UPWARD or CYCLE line; every supplier named is earlier in the merge order; no section cites a later part of this family.
- Ownership: searched the open roadmaps and main for variables with a dawn test, projections of contexts, reads in the residue and subadditivity under LocalCore; no other roadmap states them. SimultaneousFeasibilityOfPrices 5.18–5.19 and PressureLawsAndTaggedPacketsPartIV 1.1(e)–(f) state neighbouring results for a sound wallet and for flows; the README compares with them and does not restate them.
- Locators: OAI26TSF, 11 verified at the printed pages (Section 10.2.1 p. 277; Definition 10.12 p. 278; the four laws pp. 278–279; the readiness rule p. 279; Definition 10.13 p. 279; Section 10.2.2 p. 279; Theorem 10.14 p. 280; Definitions 10.15 and 10.16 p. 281; Section 10.2.3 with deletion, the triangular inequality and substitution p. 283; the addition of arrows and subadditivity p. 284), and the eight numbered differences of "Relation to the manuscript" each read against the manuscript (OAI26TSF lines 13886–13923, 14020–14041, 14107–14167). OAI26lib: the 17 files of FQ/Press and LEX/Stitch.lean opened; every declaration name of the 16 Locators lines (over 250) found in its file; none of the files contains sorry, axiom or native_decide; the statements of Shear.lean (triangle, restrict, augment, dpi, tern) equal 4.16(a)–(e) with their hypotheses; the proof of Song.tiny in Tempo.lean obtains the inequality of 4.15(d) before it uses tininess, as the README says; span in Fare.lean and local_pair, local_many in Marginal.lean assume Local, respectively LocalCore, at one context only, as 2.5(a) and 2.8(e) state.
- Policy: the pull request changes only this package's folder; no supplier addition is made and none is needed (no gap, no "must provide"); no pull-request number, process narrative, machine path or extraction line number in the README or the docstring.
- What the README adds to the filed text, each checked above: 2.8(e) and 4.15(d) as stated clauses, the names (R1) and (R2), the conventions with witnesses, the Checks beyond the three filed ones, the comparisons of 2.5, 2.7 and 3.9, and the clause on SimultaneousFeasibilityOfPrices 5.19 in the comparison of 4.16.
- Filed text: 17 sections compared, with the scope paragraph, the conventions and (S1)–(S3); departures: none. Statements, hypotheses and statuses (T1 and definitions throughout) are as filed in board issue 41568; the letter h of §16(e) is written k, the entropy being h; the filed citations are carried under the suppliers' present numbering, as the Conventions table records, and the stitching of ActivationOfProjectedProducts is cited together with the same relation in SimultaneousFeasibilityOfPrices 1.21.

## Not verifiable

- Of the library, the statements of Shear.lean, Tempo.lean, Marginal.lean, Fare.lean, LEX/Stitch.lean and the definitions of Slab, Sink and Window were compared with the README clause by clause; for the other files only the declaration names were matched, and nothing was built.
- The three parts of the HyperfiniteLengthCategories family are read at accepted texts on the board that are not yet in the roadmap repository: their section numbers can still change before they arrive, and no tool resolves these citations meanwhile.
- GlobalAndLocalRegistersPartII, PartIV and PartV, named as consumers and in the scope section, exist on the board as filed targets only; what the README says they use or build was compared with their filed texts (the charge of a guard, the market and the motor of a lab, the eye of a layout occur there), not with a roadmap text.
- Whether the direction check counts an edge for the unsigned citations of N01 cannot be read from its output; it reports no problem either way.
- No Lean was elaborated: the file has no declaration.

## Source issues

- none

## For the human reviewers

- **Licence.** The sources' repository carries the Apache License 2.0 with the copyright line of its appendix not filled in (README, "Sources and statuses"; the manifest's version notes). The README restates the statements of 17 Lean files in prose; `Suggested.lean` adapts no declaration.
- **Arrangement.** The 16 sections correspond one to one to the 17 files of the library folder FQ/Press, as the filed text of board issue 41568 sets them out; the order is forced by the needs lines; the four layers are the README's own.
- **Suppliers not yet in the roadmap repository.** HyperfiniteLengthCategories and its Parts II and V are accepted texts on the board only; 40 of the 106 supplier citations go to them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "022ee40fb526710b1ae3fdc3bc71c06b4c8bbbca", "job": "RT-GlobalAndLocalRegistersPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
