<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46352#issuecomment-8091426168 -->
Red team round 1 pass b (claude) of 022ee40

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (OAI26TSF Definitions 10.12, 10.13, 10.15, 10.16, law 3, the three paragraphs of Section 10.2.3; the docstrings and statements of Shear, Tempo, Record and Marginal of OAI26lib), none shared beyond a seven-word run in the one-line definition of entropy (OAI26TSF line 13887), which the mathematics forces; largest share OAI26lib, 16 of 23 section locators; contents compared with OAI26lib: sections 1.1–4.16 correspond one to one to the seventeen files of its folder FQ/Press, as the filed text prescribes section by section, in an order the files' imports force (Shear imports Tempo and Mirror, Tempo imports Song); the four layers are the roadmap's own. Reported to the human reviewers.

**Research link:** The sections restate the price laws that OpenAI (2026), the manuscript on Tate–Shafarevich groups, uses on the way to its Theorem 10.14 on categories of global and local registers, whose delivery its formal proofs of three results on elliptic curves and abelian varieties use; README Summary and OAI26TSF Section 10.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline targets are carried by the OpenAI collection (openai/math, FQ/Press, read at commit 25d68c0; 18 files, no sorry, axiom or native_decide), which meets the tests of published and personal mathematics and of fit; the field is mathematics; no cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding; one small correction and one format note, neither blocking. Every statement of the sixteen sections was instantiated and recomputed (table below), every supplier citation was opened where the supplier now stands, every locator into the two sources was checked against the text, and the filed text was compared section by section.

## C01 — The filed section locators for the later parts of the family are dropped in the ownership list

A reader who wants to know where the market and the motor of a lab, or the delivery, are constructed is sent to a whole roadmap. The filed text (Scope paragraph, board issue 41568) cites the model of a motor and its rolls as Part II §§14 and 16, the market and the motor of a lab as Part IV §10(b)–(c), a delivery as Part V §16(d), and the delivery class as Part I §15(d). The package's "Scope and ownership" (the last bullet of "It leaves to named roadmaps", line 543, and the first, line 539) names GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIV and GlobalAndLocalRegistersPartV with no section, and GlobalAndLocalRegisters §5.15 without its clause (d). Those three parts have only their filed targets on the board, so they have no numbering of their own yet; GlobalAndLocalRegisters at its open head handles the same situation by writing "the family's §10(b) of that Part". The same form here would carry the filed locators: "GlobalAndLocalRegistersPartII (the family's §§14 and 16 of that Part)", "GlobalAndLocalRegistersPartIV (the family's §10(b)–(c))", "GlobalAndLocalRegistersPartV (the family's §16(d))", and "GlobalAndLocalRegisters §5.15(d)". No statement of this part depends on it.

## N01 — The Lean docstring counts five headline theorems and the Summary lists four

The module docstring of `Suggested.lean` says "None of the five headline theorems" (it separates the entropy bounds from subadditivity), while the Summary of the README has four headline bullets (Entropy, Shifts, Deleting an input, Substitution). Either count is defensible; one word ("the headline theorems, in five groups") would make them agree.

## The adversarial pass

`Suggested.lean` declares nothing (an empty namespace under a module docstring), so the table of Lean declarations is empty: 0 declarations, no binder, instance or universe to compare. The README targets:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| (S1) moderate x has |x| < M, x/M tiny, M ≥ 2 | x = v(G)^n; k = 0 and all k | Γ > v(G)^(n+k) from 1 ≺_v(G) Γ, Γ ≤ M: |x|·v(G)^k < M; M ≥ Γ > v(G) ≥ 2 | holds | none |
| (S3) depth ≼ A gives depth < J | depth = 2A, depth = J | 2A ≤ 2¹·A < J; J ≼ A contradicts A ≺ J | holds | none |
| (R1) | φ = 0, ψ = −f; S = t∘(−f) | t∘0 ≤ S (constant), t∘(−f) ≤ S, so t∘(0 − (−f)) = t∘f ≤ t∘(−f) | holds, and is the step used in 4.16(d) | none |
| (R2) | read (d, ℓ, g∘k), d ≤ B | agreement at depths ≥ d implies agreement at depths ≥ B, so same k | holds | none |
| twist witness | ℤ/3, f = id, (a, b) = (1, 2) | b − f(a) = 1; f(a) − b = −1 = 2 | as stated | none |
| 1.1(c) scaling; Check at a = M | a moderate; a = M | eval(a·r) = a·eval r ≈ val(res(a)·x); M > v(G)^n for all n, res(M) = 0 by the definition of res off the moderate elements | holds; the Check is a true negative control | none |
| 1.1 Check, two-point sum | r = (1, 2) | sum reader = 3, res 3 = res 1 + res 2; average would be 3/2 | holds | none |
| 1.2(b) active ⇒ good | depth ≼ A | depth < J by (S3), Fits_M: the definition of a good token in the supplier | holds | none |
| 1.2(c), empty stage | idx empty | cardinality 0, no slot to be awake | sound | none |
| 1.3 window and On | sound c; empty c; a slot aux(a) | menu {t_i} of at most card idx(c) ≤ M good tokens; slot list ≤ M ≤ M^5; aux(a) is no key | holds; negative control holds | none |
| 1.4(a) 0 ≤ rate ≤ size | vol(t) = 0 | 0 ≤ rate ≤ res 0 = 0 | holds | none |
| 2.5(a) step bound | a = 0; a = −1; err = 0; (x, y) = (a, −a) and (0, a) | 0 ≤ fare(v, step a) − a·r + |a|·err; fare(v, step a) ≤ a·r + |a|·err; at a = 0: |fare| ≤ 0 | holds | none |
| 2.5 Check, table −1 on one-slot contexts | c with two slots, err = 2 | all values at c are 0, so LocalCore(p, c); 0 ≤ −s₁ − s₂ + 2 for |s_i| ≤ 1; rates −1; at a = −1: |0 + (−2)| = 2 ≤ 2 | holds, consistent with (a) | none |
| 2.6(c) additivity of records | x ⊔ step(d, v, 0) | a + 0; reader defect ≤ 1/M, tiny by (S1) | holds | none |
| 2.7(b) | f constant; f injective; a = 0, −1; one-point Ω_c (both constant and injective) | h = 0; h = rate; fare(tap) = res(max(a, 0))·rate = 0 at a ≤ 0; rate(c) = 0 when ex(1, id) ≤ 0 | consistent | none |
| 2.7(b) gap | a = 0, b = 1; a = −5, b = −3 | 0 ≤ h − fare(tap 1); ex(−5, f) with cold ex(2, f) gives ex(−3, f), b − a ≥ 0 | holds | none |
| 2.8(c) marginals | x = y∘f; f = second projection of c ⊔ d | block Same as one(y) ⊔ zero reel; h(x) = h(y) + 0 | holds | none |
| 2.8(d), (e) | empty family; y = z = x; x constant | ent(x) ≤ 0; ent(x) ≤ 2·ent(x) so ent(x) ≥ 0; hence 0 | holds; agrees with 2.7 Checks and with the table of the 2.5 Check (all values 0 at c) | none |
| 3.9 additivity of the dawn test, ℤ/4 | s₁ ≥ s₂; s₁ < s₂ with (y, y′) = (1, 1), (0, 1) | borrow needs the low digits at depth ≥ s₂; differences 0 and 3 have high digits 0 and 1 | additive exactly when s₁ ≥ s₂ | none |
| 3.9 Comparison, peel not additive | peel(1 + 1) | peel(2) = (0, 1), peel(1) + peel(1) = (0, 0) | differ, as stated | none |
| 3.10(a) | one slot, start −H < 0 | read at depth −H determines id at −H, not at H | holds; Check holds | none |
| 3.10(b), (c) | d = 0; B ≤ d − H | at d = 0 the target is the first scene; symbols of late(y, d) read at depth s_i + d ≥ d − H ≥ B, so (R2) then (R1) with (code₁, 0) = (code₁, code₂) − (0, code₂) | holds | none |
| 3.10(d) | f = 0 | k = mix(f) + n with n = f∘code_x∘pr₁; u shifted by −d bounded by max(K, B) − d ≤ −H | holds | none |
| 3.11 | late(x, Γ); empty stage | starts s + Γ not moderate; no start to test | Check holds | none |
| 3.12(c) | f = 0; composite with a face; pair | h(mix 0) = h(code_y) = rate(y), equality; mix(f∘g) = mix(f)∘(g′ × id); h(mix f) ≤ rate(y) + rate(w) | holds | none |
| 3.13 | empty product; x ⊔ y | stage empty, h = 0 ≤ 0; id = pair(fst, snd) with faces into flat beds | holds | none |
| 4.14 | t = 0; t ⊠ 0 | price(0) = 0; price(t∘fst) = price(t) | holds | none |
| 4.15(b) | d and −d | gross(late) ≤ gross + res(d)·rate and gross ≤ gross(late) + res(−d)·rate | equality | none |
| 4.15(d) | starts 0, u = ex(0, id), t = ex(1, id), d = 1; d = Γ | gross(u) = 0, gross(t) = rate(x): rate ≤ 0 + rate; at d = Γ, res Γ = 0 would give rate ≤ 0 | sharp; the moderate hypothesis is needed | none |
| 4.16(a) | t = 0; u = 0 | price(u) ≤ price(0 ⊠ u) = price(u); gives (b) | holds | none |
| 4.16(c) | f = 0 | twist(0) = snd, both sides price(t); general: gross(t∘twist f) ≤ gross(0_x) + gross(t) + res(d)·(h(mix f) − rate(y)) | holds | none |
| 4.16(d) | f = 0 | k₀∘ι₁ = t∘(0 − f) = t∘(−f); t∘f ≤ t∘(−f) by (R1) | holds | none |
| 4.16(e) | g = k; g = 0 | twist(id)((k, g), (0, f)) = (−k, f − g); a(−k, f − g) = t(f − g + k) | holds | none |
| 4.16 Comparison with the Shannon statements | first statement with W = 0, (X, Z) = (−Y, f(X)); second with B = 0, last label −f(X) | H(Y) + H(ψ(f(X))) ≤ H(f(X) − Y) + H(ψ(Y)); H(ψ(Y − f(X))) + H(Y) ≤ H(ψ(Y)) + H(Y − f(X)) | as stated | none |

Headline theorems (step 8): entropy bounds 2.7(b); subadditivity 2.8(d) and 2.8(e); shifts 4.15(b) and 4.15(d); deleting an input 4.16(a); substitution 4.16(d) and 4.16(e). None is statable at the pins: the pinned Mathlib and Tau Ceti have no table on queries, no test with depths, no internal universe with a residue field at a scale and no observer (searched by object in the pinned Tau Ceti; the only entropy there is the Shannon entropy of a label). The module docstring names each and what it lacks. Nothing is stated, so nothing is padding.

Supplier citations of the `*Needs:*` lines, each opened where the supplier now stands (the open head of its pull request, or the accepted design on the board for the three HyperfiniteLengthCategories roadmaps, which have no pull request in the roadmap repository yet):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §2.5 | yes, open head | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 1.1 | GlobalAndLocalRegisters §2.6 | yes, open head | yes | needed, Done, the ticket of the empty menu needed; (b) a world with Done; (c) the evaluation rule |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, plots over probes, legal elements |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations; (b) their laws |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny, closure of moderate elements |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, its laws |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (b) res of a legal moderate family is legal; (d) small types |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes, accepted design on the board | yes | (a) finite-support measures, count; (c) slim measures |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.11 | yes, accepted design on the board | yes | (a) moderate mass; (c) residue integrals; (d) the approximation ∫g dμ =ₐ val ∫ᴿf dμ |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types (transfers of finite types, subtypes, dependent sums); (b) residue sums and their monotonicity |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.1 | yes, accepted design on the board | yes | (b) worlds and internal readers Read; (c) the parameter triple |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.2 | yes, accepted design on the board | yes | (a) observers with a fullness; (d) ready |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.4 | yes, accepted design on the board | yes | (a) eval legal; (b) linear, eval(constant) = constant; (c) bounded readers; (e) blends |
| 1.2 | GlobalAndLocalRegisters §2.5 | yes, open head | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head | yes | (c) contexts and reveals; (d) clocks, tables, ent_p = p(c, none, 0, ex(1, f)), rate_p; (e) catalogs, key and aux slots |
| 1.2 | SimultaneousFeasibilityOfPrices §1.2 | yes, open head | yes | (b) depth a natural number, Fits_m; (c) the token catalog |
| 1.2 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | yes | (a) good tokens (Fits_M, depth ≤ J), menus of at most M good tokens, fitting (at most M^5 slots), Clamp; (b) Blanket contains Invariant; (c) Prices gives Local(p, c, 1/M) and rkey ≤ vol; (g) joints and Adds; (h) tickets and Holds |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps, predicates, internal finiteness |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations; (b) their laws |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny, closure of moderate elements |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (b) res of a legal moderate family is legal; (d) small types |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types (transfers of finite types, subtypes, dependent sums); (b) residue sums and their monotonicity |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes, open head | yes | price readers with Blanket at every world; requested tickets; (b) quotes bounded by a real independent of the world; (c) frames and good worlds |
| 1.3 | GlobalAndLocalRegisters §2.5 | yes, open head | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 1.3 | GlobalAndLocalRegisters §2.6 | yes, open head | yes | needed, Done, the ticket of the empty menu needed; (b) a world with Done; (c) the evaluation rule |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head | yes | (a) reindexings; (b) Invariant, monotone in the scene; (c) LocalCore: zero law, stitch law, cold scaling; (d) Local with |s_i| ≤ 1 |
| 1.3 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | yes | (a) good tokens (Fits_M, depth ≤ J), menus of at most M good tokens, fitting (at most M^5 slots), Clamp; (b) Blanket contains Invariant; (c) Prices gives Local(p, c, 1/M) and rkey ≤ vol; (g) joints and Adds; (h) tickets and Holds |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations; (b) their laws |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny, closure of moderate elements |
| 1.4 | GlobalAndLocalRegisters §1.3 | yes, open head | yes | price readers with Blanket at every world; requested tickets; (b) quotes bounded by a real independent of the world; (c) frames and good worlds |
| 1.4 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head | yes | (c) contexts and reveals; (d) clocks, tables, ent_p = p(c, none, 0, ex(1, f)), rate_p; (e) catalogs, key and aux slots |
| 1.4 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head | yes | (a) reindexings; (b) Invariant, monotone in the scene; (c) LocalCore: zero law, stitch law, cold scaling; (d) Local with |s_i| ≤ 1 |
| 1.4 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | yes | (a) good tokens (Fits_M, depth ≤ J), menus of at most M good tokens, fitting (at most M^5 slots), Clamp; (b) Blanket contains Invariant; (c) Prices gives Local(p, c, 1/M) and rkey ≤ vol; (g) joints and Adds; (h) tickets and Holds |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, its laws |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types (transfers of finite types, subtypes, dependent sums); (b) residue sums and their monotonicity |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.4 | yes, accepted design on the board | yes | (a) eval legal; (b) linear, eval(constant) = constant; (c) bounded readers; (e) blends |
| 2.5 | GlobalAndLocalRegisters §1.2 | yes, open head | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 2.5 | GlobalAndLocalRegisters §1.3 | yes, open head | yes | price readers with Blanket at every world; requested tickets; (b) quotes bounded by a real independent of the world; (c) frames and good worlds |
| 2.5 | GlobalAndLocalRegisters §2.5 | yes, open head | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 2.5 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head | yes | (a) reindexings; (b) Invariant, monotone in the scene; (c) LocalCore: zero law, stitch law, cold scaling; (d) Local with |s_i| ≤ 1 |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | yes | (a) good tokens (Fits_M, depth ≤ J), menus of at most M good tokens, fitting (at most M^5 slots), Clamp; (b) Blanket contains Invariant; (c) Prices gives Local(p, c, 1/M) and rkey ≤ vol; (g) joints and Adds; (h) tickets and Holds |
| 2.5 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | (a) tapes, scenes, step, tap, ⊔; (b) order facts and the clamp sandwich; (c) stitching of steps, of a tape with 0, of two taps; (d) fare laws; (f) clamps of taps |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations; (b) their laws |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny, closure of moderate elements |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, its laws |
| 2.6 | GlobalAndLocalRegisters §1.2 | yes, open head | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 2.6 | GlobalAndLocalRegisters §1.3 | yes, open head | yes | price readers with Blanket at every world; requested tickets; (b) quotes bounded by a real independent of the world; (c) frames and good worlds |
| 2.6 | GlobalAndLocalRegisters §2.5 | yes, open head | yes | inputs with 1 ≤ A ≺ J and 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 2.6 | GlobalAndLocalRegisters §2.6 | yes, open head | yes | needed, Done, the ticket of the empty menu needed; (b) a world with Done; (c) the evaluation rule |
| 2.6 | SimultaneousFeasibilityOfPrices §1.4 | yes, open head | yes | (a) blocks, cost, ⊔ and Π of blocks |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | yes | (a) good tokens (Fits_M, depth ≤ J), menus of at most M good tokens, fitting (at most M^5 slots), Clamp; (b) Blanket contains Invariant; (c) Prices gives Local(p, c, 1/M) and rkey ≤ vol; (g) joints and Adds; (h) tickets and Holds |
| 2.6 | SimultaneousFeasibilityOfPrices §2.9 | yes, open head | yes | (b) Same and equal cost under Invariant; (c) piles; (d) taps along reindexings and through a factor |
| 2.6 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | (a) tapes, scenes, step, tap, ⊔; (b) order facts and the clamp sandwich; (c) stitching of steps, of a tape with 0, of two taps; (d) fare laws; (f) clamps of taps |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations; (b) their laws |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny, closure of moderate elements |
| 2.7 | GlobalAndLocalRegisters §1.2 | yes, open head | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 2.7 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head | yes | the stitched family (generator, 0, sums, smaller tests); (a) larger X, Y; (f) the left rule |
| 2.7 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | (a) tapes, scenes, step, tap, ⊔; (b) order facts and the clamp sandwich; (c) stitching of steps, of a tape with 0, of two taps; (d) fare laws; (f) clamps of taps |
| 2.7 | ActivationOfProjectedProducts §2.3 | yes, open head | yes | (d) stitching for any ports, with passage to larger tests, pull-backs, shifts and sums |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, its laws |
| 2.8 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head | yes | (c) contexts and reveals; (d) clocks, tables, ent_p = p(c, none, 0, ex(1, f)), rate_p; (e) catalogs, key and aux slots |
| 2.8 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head | yes | (a) reindexings; (b) Invariant, monotone in the scene; (c) LocalCore: zero law, stitch law, cold scaling; (d) Local with |s_i| ≤ 1 |
| 2.8 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head | yes | the stitched family (generator, 0, sums, smaller tests); (a) larger X, Y; (f) the left rule |
| 2.8 | SimultaneousFeasibilityOfPrices §2.9 | yes, open head | yes | (b) Same and equal cost under Invariant; (c) piles; (d) taps along reindexings and through a factor |
| 2.8 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | (a) tapes, scenes, step, tap, ⊔; (b) order facts and the clamp sandwich; (c) stitching of steps, of a tape with 0, of two taps; (d) fare laws; (f) clamps of taps |
| 2.8 | ActivationOfProjectedProducts §2.3 | yes, open head | yes | (d) stitching for any ports, with passage to larger tests, pull-backs, shifts and sums |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 2.8 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, plots over probes, legal elements |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types (transfers of finite types, subtypes, dependent sums); (b) residue sums and their monotonicity |
| 3.9 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head | yes | (c) contexts and reveals; (d) clocks, tables, ent_p = p(c, none, 0, ex(1, f)), rate_p; (e) catalogs, key and aux slots |
| 3.9 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | (a) tapes, scenes, step, tap, ⊔; (b) order facts and the clamp sandwich; (c) stitching of steps, of a tape with 0, of two taps; (d) fare laws; (f) clamps of taps |
| 3.9 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | ports, reads, tests, determination, Can, ≤ |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 3.10 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head | yes | the stitched family (generator, 0, sums, smaller tests); (a) larger X, Y; (f) the left rule |
| 3.10 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | (a) tapes, scenes, step, tap, ⊔; (b) order facts and the clamp sandwich; (c) stitching of steps, of a tape with 0, of two taps; (d) fare laws; (f) clamps of taps |
| 3.10 | ActivationOfProjectedProducts §2.3 | yes, open head | yes | (d) stitching for any ports, with passage to larger tests, pull-backs, shifts and sums |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | ports, reads, tests, determination, Can, ≤ |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 3.11 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny, closure of moderate elements |
| 3.11 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (c) a legal family of moderate values has a moderate bound |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types (transfers of finite types, subtypes, dependent sums); (b) residue sums and their monotonicity |
| 3.12 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | ports, reads, tests, determination, Can, ≤ |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types (transfers of finite types, subtypes, dependent sums); (b) residue sums and their monotonicity |
| 4.14 | GlobalAndLocalRegisters §1.2 | yes, open head | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 4.15 | GlobalAndLocalRegisters §1.2 | yes, open head | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 4.15 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head | yes | (a) reindexings; (b) Invariant, monotone in the scene; (c) LocalCore: zero law, stitch law, cold scaling; (d) Local with |s_i| ≤ 1 |
| 4.15 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head | yes | the stitched family (generator, 0, sums, smaller tests); (a) larger X, Y; (f) the left rule |
| 4.15 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | (a) tapes, scenes, step, tap, ⊔; (b) order facts and the clamp sandwich; (c) stitching of steps, of a tape with 0, of two taps; (d) fare laws; (f) clamps of taps |
| 4.15 | ActivationOfProjectedProducts §2.3 | yes, open head | yes | (d) stitching for any ports, with passage to larger tests, pull-backs, shifts and sums |
| 4.15 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | ports, reads, tests, determination, Can, ≤ |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 4.15 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, its laws |
| 4.16 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head | yes | (a) reindexings; (b) Invariant, monotone in the scene; (c) LocalCore: zero law, stitch law, cold scaling; (d) Local with |s_i| ≤ 1 |
| 4.16 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | (a) tapes, scenes, step, tap, ⊔; (b) order facts and the clamp sandwich; (c) stitching of steps, of a tape with 0, of two taps; (d) fare laws; (f) clamps of taps |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | bounded, shifted, additive tests; clause (o), with ex(d, id) additive and pull-backs along constant maps below every test |
| 4.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny, closure of moderate elements |
| 4.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) x ≤ y iff val x ≤ₐ val y; (b) res, 0 off the moderate elements, its laws |

Dependency check, output: `depcheck: 154 roadmaps, 802 edges, 0 problem(s)`.

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; PressureLawsAndTaggedPacketsPartIV; ActivationOfProjectedProducts; PressureLawsAndTaggedPackets` and `sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Source independence: 12 passages compared with 2 sources (OAI26TSF Definitions 10.12, 10.13, 10.15, 10.16, law 3, the three paragraphs of Section 10.2.3; the docstrings and statements of Shear, Tempo, Record and Marginal of OAI26lib), none shared beyond a seven-word run in the one-line definition of entropy (OAI26TSF line 13887), which the mathematics forces; largest share OAI26lib, 16 of 23 section locators; contents compared with OAI26lib: sections 1.1–4.16 correspond one to one to the seventeen files of its folder FQ/Press, as the filed text prescribes section by section, in an order the files' imports force (Shear imports Tempo and Mirror, Tempo imports Song); the four layers are the roadmap's own. Reported to the human reviewers.

Research link: The sections restate the price laws that OpenAI (2026), the manuscript on Tate–Shafarevich groups, uses on the way to its Theorem 10.14 on categories of global and local registers, whose delivery its formal proofs of three results on elliptic curves and abelian varieties use; README Summary and OAI26TSF Section 10.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline targets are carried by the OpenAI collection (openai/math, FQ/Press, read at commit 25d68c0; 18 files, no sorry, axiom or native_decide), which meets the tests of published and personal mathematics and of fit; the field is mathematics; no cited author matches the pull request's author.

## Verified sound

- Targets read: all 16 sections (1.1–4.16) with every clause, the Conventions with (S1)–(S3), (R1), (R2) and the four conventions with witnesses, and the eight differences of "Relation to the manuscript". Lean declarations read: 0 (the file declares none); its docstring was read against the README.
- Checks tested: all 44, each recomputed against the statement of its section and against the other Checks on the same object; none false, none vacuous. The Checks at a = M (1.1), at an auxiliary slot (1.3), at the table −1 on one-slot contexts (2.5), at s₁ < s₂ (3.9), at late(x, Γ) (3.11) and at d = Γ (4.15) are negative controls that fail as claimed.
- Locators verified: every number and page given for OAI26TSF (its 7 section locators, the section "Relation to the manuscript" and the References entry), by section, definition and printed page (pp. 277–284, read from the running heads); all into OAI26lib: the roughly 250 declaration names of the 18 locator lists all exist in the named files at commit 25d68c0, the three private lemmas (span, local_pair, local_many) have the hypotheses of 2.5(a) and 2.8(e) (Local(p, c, err), respectively LocalCore(p, c) alone), the five theorems of Shear have the hypotheses of 4.16(a)–(e), and the proof of Song.tiny reaches gross(t) ≤ gross(u) + res(d)·rate before it uses that res(d) = 0, with only the moderateness of d used up to there, as 4.15 says of its clause (d).
- Sibling citations checked: 106 items of `*Needs:*` lines (table above), and the comparisons: SimultaneousFeasibilityOfPrices §§5.18(b), 5.18(c) and 5.19, PressureLawsAndTaggedPacketsPartIV §1.1(e)–(f), PressureLawsAndTaggedPacketsPartV §1.2(c) and the section it adds to EntropyAndSourceCoding, EntropyAndSourceCoding §1.1 on main, GlobalAndLocalRegisters §§3.9, 3.10 and 5.15. The homonyms of "Words with other meanings" were found where named in six roadmaps sampled (PressureLawsAndTaggedPacketsPartIV and PartV, SimultaneousFeasibilityOfPricesPartIII and PartIV, ArithmeticTensorProductFormulaPartVI, RestrictionSpacesOfStations, KirbyCalculus).
- Ownership: no roadmap on main or at an open head states scores and reads, stages, windows, records, the entropy of exact reads in the residue, variables with an additive dawn test, beds, admissible links, flat beds or prices of tests on beds; the nearest objects (the entropy readers of bundles and the namings of GlobalAndLocalRegisters, the flow entropy of PressureLawsAndTaggedPacketsPartIV, the wallet lemmas of SimultaneousFeasibilityOfPrices) are different objects and are named as comparisons. No supplier addition is made, and none is needed: every input of a route is a section of this roadmap, a cited section, or a Mathlib declaration (`Finset.induction_on`, in Mathlib/Data/Finset/Insert.lean at the pin).
- Policy: the pull request changes only the package's folder; no pull-request number, process narrative, `lemma`, `set_option` or algorithm in the README or the Lean file; every section has a locator and a `*Needs:*` line.
- Merge order: every roadmap cited on a `*Needs:*` line is earlier in the order; no UPWARD or CYCLE line.
- Filed text: 17 sections compared, with the Scope, status, ownership and notation paragraphs; departures: none (C01 concerns the locators of four citations, not a statement or a status). Beyond the filed text the package adds 2.8(e) and 4.15(d), both checked against the library's proofs, and Checks, which were recomputed. The filed letter h of §16(e) is k here, h being the entropy.

## Not verifiable

- The uses listed under "Downstream consumers" for GlobalAndLocalRegistersPartIV and GlobalAndLocalRegistersPartV: those parts have only filed targets on the board and no roadmap text to open.
- The three HyperfiniteLengthCategories roadmaps were read as accepted designs on the board; their section ids can still change when they are packaged, and the unsigned citations (for instance `HyperfiniteLengthCategoriesPartII 2.6`) are not read by the section check until those roadmaps exist in the roadmap repository.
- That `Function.LeftInverse` is in Lean core, as the supplier contracts say: the core sources were not opened.
- The library was read as text; nothing was built, so "closed term" was checked as the absence of sorry, axiom and native_decide in the 18 files, not by compilation.

## Source issues

- none

## For the human reviewers

- Licence: the README's sixteen sections restate, file by file, the seventeen files of FQ/Press of openai/math (Apache-2.0 per the repository's LICENSE as the filed text reports it; the Lean files carry no copyright line). `Suggested.lean` declares nothing, so no Lean is adapted.
- Arrangement: sections 1.1–4.16 map one to one onto those files (the filed text prescribes this); whether a restatement so arranged is acceptable under the project's licence is a human's decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "022ee40fb526710b1ae3fdc3bc71c06b4c8bbbca", "job": "RT-GlobalAndLocalRegistersPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
