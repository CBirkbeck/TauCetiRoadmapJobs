<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46352#issuecomment-8093101348 -->
Red team round 2 pass a (claude) of c4ae7b4

Verdict: needs_changes

**Source independence:** 16 passages compared with 2 sources (8 with OAI26TSF: Definitions 10.12, 10.13, 10.15, 10.16, law 3, and the three paragraphs of Section 10.2.3; 8 with OAI26lib: the docstrings of Record, Scan, Marginal, Stitch, Sink, Mirror, Tempo and Shear), none shared beyond a six-word run in the one-line definition of the entropy (OAI26TSF line 13887), which the definition forces; largest share OAI26lib, 16 of 23 section locators; contents compared with OAI26lib: sections 1.1–4.16 correspond one to one to the seventeen files of its folder FQ/Press, as the filed text sets them out, in an order the needs lines force except for 3.9–3.10, which need no earlier section; the four layers are the roadmap's own. Reported to the human reviewers.

**Research link:** The sections restate the price calculus that the formal library of OpenAI (2026) builds toward Theorem 10.14 of the manuscript on Tate–Shafarevich groups (OpenAI, 2026, Section 10.2), whose delivery that collection's proofs of finiteness of Ш, rank equals order of vanishing, and zeros of elliptic L-functions use; rests on the README's Summary and OAI26TSF Section 10.2, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, the headlines being carried by the OpenAI collection's Lean folder FQ/Press (all 17 files read, statements matched, no sorry, axiom or native_decide); OAI26TSF is an unrefereed preprint; field: mathematics; the sources' author does not match the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The "Shifts" headline, as the Summary and the module docstring state it, lets u be any test, and it is false unless u is good

   A reader who takes the headline from the Summary, or from the docstring of `Suggested.lean` that stands in for the Lean statement, gets an inequality with a hypothesis missing. The Summary's bullet (README line 8) reads "For a good test t on a bed x, … if t ≤ u shifted by a moderate d ≥ 0, then price(t) ≤ price(u) + res(d)·rate(x)", and the third item of the docstring (lines 31–33) reads "`t ≤ u` shifted by a moderate `d ≥ 0` gives `price(t) ≤ price(u) + res(d)·rate(x)`"; in neither is anything asked of u. Section 4.15(d) asks that t and u both be good, and the library's Song.tiny, from whose proof (d) is read, takes both (OAI26lib FP/Tempo.lean, hypotheses h and k).

   Without it the inequality fails, by the mechanism of the README's own Check "(d) needs a moderate shift". Take a ready bed x with all starts 0 and rate_ω(x) ≠ 0, t = ex(1, id), u = ex(Γ, id) and d = 0. Then t is good, t ≤ u (the same map at a larger depth), and u is additive and exact but bounded by no moderate number. price(t) = rate_ω(x) by 2.7(b). The play of u is tap(code, v, Γ), whose scene lies above that of step(Γ), so at every world of the window its reader is at least Γ·(the rate reader) − Γ/M (Invariant and 2.5(a)); the evaluation is therefore at least Γ·(val rate_ω(x) + tiny) − tiny, which exceeds v(G)^n for every standard n as rate_ω(x) > 0 and Γ is not moderate. So gross_ω(u) is the junk value res = 0, price_ω(u) = 0 − 0, and the bullet would assert rate_ω(x) ≤ 0.

   The smallest repair: "for good tests t and u on a bed x with t ≤ u shifted by a moderate d ≥ 0" in the Summary, and "for good `t` and `u` on `x`" in the docstring. On the instance above u is then excluded, and with u = ex(0, id), d = 1 the bullet is the equality of the first Check of 4.15.

**Summary.** One finding (P2), two small corrections and two format notes. The finding is a missing hypothesis in the "Shifts" headline as the Summary and the module docstring of `Suggested.lean` state it; section 4.15 itself states it correctly, and the repair is three words in each place. Everything else was recomputed and holds: all sixteen sections against the seventeen library files they cite (every file read whole this round), every supplier citation at the suppliers' present heads, the manuscript locators, the Checks, and the filed text section by section. The six remarks of round 1 are settled at this head.

Source independence: 16 passages compared with 2 sources (8 with OAI26TSF: Definitions 10.12, 10.13, 10.15, 10.16, law 3, and the three paragraphs of Section 10.2.3; 8 with OAI26lib: the docstrings of Record, Scan, Marginal, Stitch, Sink, Mirror, Tempo and Shear), none shared beyond a six-word run in the one-line definition of the entropy (OAI26TSF line 13887), which the definition forces; largest share OAI26lib, 16 of 23 section locators; contents compared with OAI26lib: sections 1.1–4.16 correspond one to one to the seventeen files of its folder FQ/Press, as the filed text sets them out, in an order the needs lines force except for 3.9–3.10, which need no earlier section; the four layers are the roadmap's own. Reported to the human reviewers.

Research link: The sections restate the price calculus that the formal library of OpenAI (2026) builds toward Theorem 10.14 of the manuscript on Tate–Shafarevich groups (OpenAI, 2026, Section 10.2), whose delivery that collection's proofs of finiteness of Ш, rank equals order of vanishing, and zeros of elliptic L-functions use; rests on the README's Summary and OAI26TSF Section 10.2, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, the headlines being carried by the OpenAI collection's Lean folder FQ/Press (all 17 files read, statements matched, no sorry, axiom or native_decide); OAI26TSF is an unrefereed preprint; field: mathematics; the sources' author does not match the pull request's author.

## Round 1, remark by remark

- **Pass a, C01 (two Checks use a section their needs line omits): repaired.** The needs line of 1.3 now ends "SimultaneousFeasibilityOfPrices §1.2 (for the second Check only)", and that of 4.15 has "§2.7 (for the first Check only)"; the two Dependencies paragraphs say the same ("and its second Check SimultaneousFeasibilityOfPrices §1.2"; "2.7 (for its first Check only)"). The repair made the same addition for 3.13, whose first Check uses 2.7. No cycle: 2.7 needs nothing of Layers 3 and 4, and the section check below reports none.
- **Pass a, C02 (admissible links attributed to KirbyCalculus): repaired.** The sentence now reads "A *link* (3.12) is not a framed link of KirbyCalculus." KirbyCalculus at its open head speaks of framed links from its Summary on; the pointer leads to an object that is there.
- **Pass b, C01 (filed locators of the later parts dropped): repaired.** "Scope and ownership" now has "the delivery class to GlobalAndLocalRegisters §5.15(d)", "the models of motors and their rolls (the family's §§14 and 16 of that Part)", "the market and the motor of a lab (the family's §10(b)–(c) of that Part)" and "the construction of a delivery to GlobalAndLocalRegistersPartV (the family's §16(d) of that Part)". GlobalAndLocalRegisters §5.15(d) at its open head defines a delivery.
- **Pass a, N01 (unsigned citations of the HyperfiniteLengthCategories family): settled as not actionable, and the reason holds.** The three parts are still accepted designs on the board with no text in the roadmap repository; the section check reads the present form with 0 findings and no false edge to this roadmap's own 2.5, 2.6 or 1.1 (it would report a cycle between 2.5 and 2.6 if it read `HyperfiniteLengthCategoriesPartII 2.6` as this roadmap's). Not raised again.
- **Pass a, N02 and pass b, N01 (five against four headlines): repaired.** The docstring now reads "None of the headline theorems is statable at the pins … They are listed below in five items: the four headings of the README's Summary, with its first heading, entropy, split into the bounds and subadditivity".
- **Pass a, N03 ("private lemma"): repaired.** The Locators of 2.5, 2.8 and 4.15 say "a private theorem" and "private theorems"; span, local_pair, local_many and give are each declared so (OAI26lib FP/Fare.lean, FP/Marginal.lean, FP/Tempo.lean).

No repair introduced an error: the three needs lines, the homonym sentence, the four locators and the docstring sentence were each reread against the supplier or the file they name. The docstring sentence that was repaired sits two items above the one S01 is about; S01 is not caused by the repair (the wording of the third item is that of round 1).

## C01 — In the Summary, "a test on it is good if it is additive, qualified and bounded by a moderate number" leaves out that the bed is ready

Section 4.14(a) makes readiness of the bed part of "good", and the routes use it (4.14(b) takes the moderate clamp of x from 3.11). In the Summary (line 5) the sentence follows "A bed is *ready* if …", so "on it" can be read as "on a ready bed" or as "on a bed"; in the second reading the Shifts bullet, which says "a good test t on a bed x", has no readiness at all. "A test on a ready bed is *good* if …" removes the doubt.

## C02 — The third Check of 1.4 cites a Check of GlobalAndLocalRegisters that treats another query

"The lower bound needs no window" (line 146) says that the block with starts 0 and no test is clamped by 0 and gives the pointer "GlobalAndLocalRegisters §1.3, Checks". The Check there ("The empty query") is about the query with the empty context; the Check here needs the one-slot context single(s). What covers it is the statement GlobalAndLocalRegisters §1.3(b): |quote(u)(w)| ≤ d·M^20 with d the maximum of 0, the absolute values of the starts and the depths of the reads, which is 0 for starts 0 and the test 0 on any context. The claim is true; the pointer should be "§1.3(b)".

## N01 — The route of 1.1(d) cites clause (b) of HyperfiniteLengthCategoriesPartII 2.7 for "res preserves plots", where the filed text cites clause (a)

The filed route of §1 (board issue 41568) has "HLC II §7(a)", the clause on families over a probe; the README has "§2.7(b)", the clause on lifts over an internal type, and the supplier contracts list "(b) lifts". Both give the step, a probe being a testable internal type; (a) is the clause that speaks of plots over a probe, as 1.1(d) does.

## N02 — SimultaneousFeasibilityOfPrices §1.5(a) is cited in (S1) and listed in the supplier contracts, and stands on no needs line

(S1) is used by 1.3, 2.5 and 2.6. Its proof needs only Γ ≤ M, which GlobalAndLocalRegisters §2.5(b), on those needs lines, states; so no route lacks an input. Either drop "§1.5(a) the scale" from the contracts or add it to the needs line of 1.3.

## Declarations of `Suggested.lean`

| declaration | section, variables, instances | README target | values on each side | result |
| --- | --- | --- | --- | --- |
| none | a module docstring and the empty namespace `TauCetiRoadmap.GlobalAndLocalRegistersPartIII`; one import, `Mathlib.Algebra.Group.Hom.Defs` (exists at the pin; `AddMonoidHom` is declared there); no `variable`, `sorry`, `set_option`, `lemma` | the five items of the docstring: 2.7(b); 2.8(d), (e); 4.15(b), (d); 4.16(a); 4.16(d), (e) | items 1, 2, 4, 5 agree with the README clause by clause; item 3 omits that u is good (S01) | not statable: the pinned Mathlib and Tau Ceti have no test with depths, no table on queries with LocalCore, no internal universe with a residue field at a scale and no observer (searched Tau Ceti for LocalCore, reveals, Stitch, Slab, Hyperreal: nothing of this kind); 2.8(e), the one headline free of the internal universe, would need contexts, tests, Can, stitching and tables encoded in the file; nothing is stated in their place |

## The adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| (S1) | k = 0; x = v(G)^n | Γ > v(G)^(n+k) for all k from 1 ≺_v(G) Γ, Γ ≤ M (GlobalAndLocalRegisters §2.5(b)); \|x\|·v(G)^k < M; at k = 0, \|x\| < M | holds | none |
| (S3) | depth = 2A | \|depth\| ≤ 2¹·A; A ≺ J gives J > 2ⁿ·A for all n | holds | none |
| (R1) | ψ = −f, φ = 0 | t∘f ≤ t∘0 + t∘(−f) ≤ t∘(−f), the step used in 4.16(d) | holds | none |
| (R2) | a probe read (d, ℓ, g∘k), d ≤ B | points agreeing on exact reads of S at depths ≥ d agree at depths ≥ B, so k and g∘k agree; Can contains reads determined at their own depth, probe or exact (PressureLawsAndTaggedPackets §1.6) | holds | none |
| 1.1(c), scaling | a = M (not moderate) | eval(constant M) = M, not moderate; res(M) = 0 by the junk clause of HyperfiniteLengthCategoriesPartII 2.6(b); "reads res(a)" fails | the hypothesis "moderate a" is needed, as the Check says | none |
| 1.1(d), sum | two-point I, readers 1 and 2 | sum = constant 3; res 3 = res 1 + res 2; the average would be 3/2 | holds | none |
| 1.1(a), On | p = false | GlobalAndLocalRegisters §2.6(b) gives w with Done(t, w) for needed t | On(false) fails | none |
| 1.2, active ⇒ good | depth = J; depth ≤ 2A | J ≼ A contradicts A ≺ J: not active; 2A < J: good if it fits | holds | none |
| 1.3, On(window) | empty stage; a stage with a slot aux(a) | empty: the empty slot list fits every menu, Done(menu(∅), w) is Prices(E, ∅, p_w); aux(a) is no key(t), so no window and not awake | holds | none |
| 1.4(a) | vol = 0; a world outside every window | 0 ≤ rate ≤ res 0; outside a window, quote at (single s, none, 0, 0) is 0 by the cap with d = 0, and Invariant gives rate ≥ 0 | holds | C02 (pointer) |
| 2.5(a) | a = 0; a = −1; err = 0; the table −1 on one-slot contexts with c of two slots | a = 0: \|fare(v, step 0)\| ≤ 0; table: every value at c is 0, singleton rates −1, Local(p, c, err) needs 0 ≤ −s₁ − s₂ + err on \|s_i\| ≤ 1, so err = 2; (a) at a = −1: \|0 − 2\| ≤ 2 | holds; the Check is exact | none |
| 2.6(c) | q = step(e, cold, 0); Same blocks | u = 0: a ≤ b; Same gives equal costs at every world under Invariant | holds | none |
| 2.7(b), bounds and injective | constant f; injective f at a = −1, 0, 1 | constant: ex(1, f) ≤ every test, h = 0; injective: res(max(a, 0))·rate = 0, 0, rate | holds | none |
| 2.7(b), gap | a = −1, b = 0, f injective; a = 0, b = 1 | −h − 0 ≤ 0 − 0; 0 − 0 ≤ h − fare(tap(f, v, 1)), the hot fare being ≤ the cold | holds for all moderate a ≤ b, as Scan.gap has it (no sign condition on a) | none |
| 2.8(a), split | i a bijection; i empty | e the empty context, r the reindexing; e = c, d empty | holds | none |
| 2.8(d), (e) | empty family; y = z = x; the pair generator | x constant, ent ≤ 0 + 0; ent(x) ≤ 2·ent(x) so ent ≥ 0; ex(1, y) from depths 1 + 0 and ex(1, z) from 0 + 1, their sum above ex(1, (y, z)) | holds | none |
| 3.9, additivity of dawn | ℤ/4 with digits, s₁ ≥ s₂ and s₁ < s₂ | s₁ < s₂: (1, 1) and (0, 1) agree on reads at depths ≥ s₂ (high digits 0, 0), y − y′ = 0 and 3 with high digits 0 and 1; s₁ ≥ s₂: low digit of y − y′ from the low digits at s₁, all four reads at s₂ | additive exactly when s₁ ≥ s₂ | none |
| 3.9, comparison with namings | peel on ℤ/4 | peel(2) = (0, 1), peel(1) + peel(1) = (0, 0) in (ℤ/2)² | a decoding need not be additive | none |
| 3.10(a) | one slot, start −H < 0 | reveals has its one read at −H; at depth H no read is ≥ H, so only constants are determined | ex(−H, id) ≤ reveals(s), not ex(H, id) | none |
| 3.10(b), (c), (d) | d = 0 in (b); B ≤ d − H in (c); max(K, B) − d ≤ −H in (d) | (b) at d = 0 is "x and 0 stitch to x"; the hypotheses equal those of Slab.wall_plain, Slab.wall and Slab.push term by term | holds | none |
| 3.11, ready | late(x, Γ), nonempty and empty stage | s and s + Γ moderate would make Γ moderate; empty stage: no start, ready for every d | holds | none |
| 3.12, admissible | f = 0; the bound by rate(x ⊔ y) | mix(0) is marginal to code_y along snd, code_y injective, h = rate(y): equality; every read on stage(x ⊔ y) has h ≤ rate(x ⊔ y) | the Check separates the two bounds | none |
| 3.13, flat | I empty | empty stage, Ω one point, h = 0, rate = 0, 0 ≤ 0 | flat | none |
| 4.14(c) | s = 0 | t ⊠ 0 = t∘fst, price = price(t) + 0 | holds | none |
| 4.15(b), (d) | zero starts, u = ex(0, id), t = ex(1, id), d = 1; d = Γ; u = ex(Γ, id), d = 0 | d = 1: rate ≤ 0 + res(1)·rate; d = Γ: res Γ = 0 would give rate ≤ 0; u not good: price(u) = 0 < rate = price(t) | (d) holds as stated in 4.15; the Summary's form fails | S01 |
| 4.16(a)–(d) | t = 0; f = 0; t = s ⊠ 0 | (a): price(u) ≤ price(0 ⊠ u) = price(u); (c): twist(0) = snd, both sides price(t); (d): t∘0 and 0 each ≤ the other, 0 ≤ price(t); (b): price(s) ≤ price(s) + 0 | holds | none |
| 4.16(e) | the composite b∘s; g = k; g = 0 | twist(id_(y⊔y))((p, q), (r, s)) = (r − p, s − q); with s = ((k, g), (0, f)): (−k, f − g), then (f − g) − (−k) = f − g + k; g = k gives f; g = 0 gives f + k | holds | none |
| Comparison of 4.16 | the three substitutions into the section PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding | first statement with (−Y, f(X), 0): H(Y) + H(ψ f X) ≤ H(Y − fX) + H(ψ Y); second with (0, Y, −fX): H(ψ(Y − fX)) + H(Y) ≤ H(ψ Y) + H(Y − fX); the first step of its route with P = (b(Y), c(Y)): H(aX) + H(cY) ≤ H(aX + bY, cY) | the three shapes are as the README writes them | none |
| Relation to the manuscript, items 1–8 | each against OAI26TSF pp. 278–284 | Definition 10.12: zero starts, depth one; 10.15: injective naming, a bar; 10.16: both signs and the endpoint rule; 10.13: both signs; law 3: one start; the triangular inequality by convexity at twice the displacement; the equality by secant slopes; the addition of arrows with an independent copy y′ | as described | none |

The direction of supply:

    depcheck: 154 roadmaps, 802 edges, 0 problem(s)

The needs of the sections:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (at e7d3cee); SimultaneousFeasibilityOfPrices (at a3ca37f); PressureLawsAndTaggedPacketsPartIV (at 9924448); ActivationOfProjectedProducts (at ecc04ee); PressureLawsAndTaggedPackets (at 4300cfd)
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier citations of the `*Needs:*` lines

GlobalAndLocalRegisters has a new head since round 1; its README is unchanged between the two heads. The other four open heads are those of round 1. The three parts of the HyperfiniteLengthCategories family were read as the accepted designs on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §2.5 | yes | yes | inputs: 1 ≤ A ≺ J, 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 1.1 | GlobalAndLocalRegisters §2.6 | yes | yes | needed tickets, Done, the empty-menu ticket needed, (b) a world with Done(t, w), (c) the evaluation rule |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer and the quotation (accepted design on the board) |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes | yes | spaces, plots over probes, legal elements (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) ≼, ≺, ≤ₐ, =ₐ; (b) their laws (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny with closure (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | (a) R_G, val, comparison through values; (b) res, 0 off the moderate elements, res(−x) = −res x for all x (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | (a) the law of R_G over probes, (b) lifts, (d) small types (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes | internal finite-support measures, count, slim (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.11 | yes | yes | (a) moderate mass, (c) ∫ᴿ, (d) approximation by a legal representative (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (a) small types: transfers of finite types, sums, dependent sums, injections; (b) residue sums, monotone (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes | (a) worlds and readers, (b) Read, (c) the parameter triple (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes | (a) observers with a fullness, (d) ready (accepted design) |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.4 | yes | yes | (a) eval legal, (b) ℝˢ-linear, constants, (c) bounded readers, (e) blends (accepted design) |
| 1.2 | GlobalAndLocalRegisters §2.5 | yes | yes | inputs: 1 ≤ A ≺ J, 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | (c) contexts, reveals, ⊔ and Π; (d) clocks, modes, tables, ent_p, rate_p; (e) catalogs, keys and auxiliaries |
| 1.2 | SimultaneousFeasibilityOfPrices §1.2 | yes | yes | (b) depth, Fits_m, vol; (c) the token catalog: tokens as keys, auxiliaries of C |
| 1.2 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices; (g) joints, Adds; (h) tickets, Holds |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer and the quotation (accepted design on the board) |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes | yes | internal maps, predicates, internal finiteness (accepted design) |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) ≼, ≺, ≤ₐ, =ₐ; (b) their laws (accepted design) |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny with closure (accepted design) |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | (a) the law of R_G over probes, (b) lifts, (d) small types (accepted design) |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (a) small types: transfers of finite types, sums, dependent sums, injections; (b) residue sums, monotone (accepted design) |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes | yes | requested tickets, price readers with Blanket at every world, (b) the cap d·M^20 on quotes, (c) frames and good worlds |
| 1.3 | GlobalAndLocalRegisters §2.5 | yes | yes | inputs: 1 ≤ A ≺ J, 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 1.3 | GlobalAndLocalRegisters §2.6 | yes | yes | needed tickets, Done, the empty-menu ticket needed, (b) a world with Done(t, w), (c) the evaluation rule |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) with |s_i| ≤ 1 |
| 1.3 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices; (g) joints, Adds; (h) tickets, Holds |
| 1.3 | SimultaneousFeasibilityOfPrices §1.2 | yes | yes | (b) depth, Fits_m, vol; (c) the token catalog: tokens as keys, auxiliaries of C |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer and the quotation (accepted design on the board) |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) ≼, ≺, ≤ₐ, =ₐ; (b) their laws (accepted design) |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny with closure (accepted design) |
| 1.4 | GlobalAndLocalRegisters §1.3 | yes | yes | requested tickets, price readers with Blanket at every world, (b) the cap d·M^20 on quotes, (c) frames and good worlds |
| 1.4 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | (c) contexts, reveals, ⊔ and Π; (d) clocks, modes, tables, ent_p, rate_p; (e) catalogs, keys and auxiliaries |
| 1.4 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) with |s_i| ≤ 1 |
| 1.4 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices; (g) joints, Adds; (h) tickets, Holds |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | (a) R_G, val, comparison through values; (b) res, 0 off the moderate elements, res(−x) = −res x for all x (accepted design) |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (a) small types: transfers of finite types, sums, dependent sums, injections; (b) residue sums, monotone (accepted design) |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.4 | yes | yes | (a) eval legal, (b) ℝˢ-linear, constants, (c) bounded readers, (e) blends (accepted design) |
| 2.5 | GlobalAndLocalRegisters §1.2 | yes | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 2.5 | GlobalAndLocalRegisters §1.3 | yes | yes | requested tickets, price readers with Blanket at every world, (b) the cap d·M^20 on quotes, (c) frames and good worlds |
| 2.5 | GlobalAndLocalRegisters §2.5 | yes | yes | inputs: 1 ≤ A ≺ J, 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 2.5 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) with |s_i| ≤ 1 |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices; (g) joints, Adds; (h) tickets, Holds |
| 2.5 | SimultaneousFeasibilityOfPrices §2.10 | yes | yes | (a) tapes, scene, step, play, tap, ⊔; (b) order and clamps; (c) stitching facts; (d) fares under LocalCore and Invariant; (f) clamps of taps |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) ≼, ≺, ≤ₐ, =ₐ; (b) their laws (accepted design) |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny with closure (accepted design) |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | (a) R_G, val, comparison through values; (b) res, 0 off the moderate elements, res(−x) = −res x for all x (accepted design) |
| 2.6 | GlobalAndLocalRegisters §1.2 | yes | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 2.6 | GlobalAndLocalRegisters §1.3 | yes | yes | requested tickets, price readers with Blanket at every world, (b) the cap d·M^20 on quotes, (c) frames and good worlds |
| 2.6 | GlobalAndLocalRegisters §2.5 | yes | yes | inputs: 1 ≤ A ≺ J, 1 ≺_v(G) Γ; statement (b) 0 ≤ Γ ≤ M |
| 2.6 | GlobalAndLocalRegisters §2.6 | yes | yes | needed tickets, Done, the empty-menu ticket needed, (b) a world with Done(t, w), (c) the evaluation rule |
| 2.6 | SimultaneousFeasibilityOfPrices §1.4 | yes | yes | (a) blocks, cost_p(v, A), ⊔ and Π of blocks |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) good tokens, menus, fitting, Clamp; (b) Blanket; (c) Prices; (g) joints, Adds; (h) tickets, Holds |
| 2.6 | SimultaneousFeasibilityOfPrices §2.9 | yes | yes | (b) Same and equal costs under Invariant, (c) piles, (d) taps along reindexings and through a factor |
| 2.6 | SimultaneousFeasibilityOfPrices §2.10 | yes | yes | (a) tapes, scene, step, play, tap, ⊔; (b) order and clamps; (c) stitching facts; (d) fares under LocalCore and Invariant; (f) clamps of taps |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) ≼, ≺, ≤ₐ, =ₐ; (b) their laws (accepted design) |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny with closure (accepted design) |
| 2.7 | GlobalAndLocalRegisters §1.2 | yes | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 2.7 | SimultaneousFeasibilityOfPrices §1.21 | yes | yes | stitching: generators, 0, sums, smaller tests; (a)–(f), (f) the left rule |
| 2.7 | SimultaneousFeasibilityOfPrices §2.10 | yes | yes | (a) tapes, scene, step, play, tap, ⊔; (b) order and clamps; (c) stitching facts; (d) fares under LocalCore and Invariant; (f) clamps of taps |
| 2.7 | ActivationOfProjectedProducts §2.3 | yes | yes | (d) stitching for tests on any type at any ports; passage to larger X, Y, pull-backs, shifts, sums, smaller tests |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | (a) R_G, val, comparison through values; (b) res, 0 off the moderate elements, res(−x) = −res x for all x (accepted design) |
| 2.8 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | (c) contexts, reveals, ⊔ and Π; (d) clocks, modes, tables, ent_p, rate_p; (e) catalogs, keys and auxiliaries |
| 2.8 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) with |s_i| ≤ 1 |
| 2.8 | SimultaneousFeasibilityOfPrices §1.21 | yes | yes | stitching: generators, 0, sums, smaller tests; (a)–(f), (f) the left rule |
| 2.8 | SimultaneousFeasibilityOfPrices §2.9 | yes | yes | (b) Same and equal costs under Invariant, (c) piles, (d) taps along reindexings and through a factor |
| 2.8 | SimultaneousFeasibilityOfPrices §2.10 | yes | yes | (a) tapes, scene, step, play, tap, ⊔; (b) order and clamps; (c) stitching facts; (d) fares under LocalCore and Invariant; (f) clamps of taps |
| 2.8 | ActivationOfProjectedProducts §2.3 | yes | yes | (d) stitching for tests on any type at any ports; passage to larger X, Y, pull-backs, shifts, sums, smaller tests |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 2.8 | HyperfiniteLengthCategories 4.9 | yes | yes | spaces, plots over probes, legal elements (accepted design) |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (a) small types: transfers of finite types, sums, dependent sums, injections; (b) residue sums, monotone (accepted design) |
| 3.9 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | (c) contexts, reveals, ⊔ and Π; (d) clocks, modes, tables, ent_p, rate_p; (e) catalogs, keys and auxiliaries |
| 3.9 | SimultaneousFeasibilityOfPrices §2.10 | yes | yes | (a) tapes, scene, step, play, tap, ⊔; (b) order and clamps; (c) stitching facts; (d) fares under LocalCore and Invariant; (f) clamps of taps |
| 3.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | ports, reads, tests, pull-back, shift, determination at depths ≥ d, Can, ≤ |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 3.10 | SimultaneousFeasibilityOfPrices §1.21 | yes | yes | stitching: generators, 0, sums, smaller tests; (a)–(f), (f) the left rule |
| 3.10 | SimultaneousFeasibilityOfPrices §2.10 | yes | yes | (a) tapes, scene, step, play, tap, ⊔; (b) order and clamps; (c) stitching facts; (d) fares under LocalCore and Invariant; (f) clamps of taps |
| 3.10 | ActivationOfProjectedProducts §2.3 | yes | yes | (d) stitching for tests on any type at any ports; passage to larger X, Y, pull-backs, shifts, sums, smaller tests |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | ports, reads, tests, pull-back, shift, determination at depths ≥ d, Can, ≤ |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 3.11 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer and the quotation (accepted design on the board) |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny with closure (accepted design) |
| 3.11 | HyperfiniteLengthCategoriesPartII 3.8 | yes | yes | (c) a legal moderate family on an internal type has a moderate bound (accepted design) |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (a) small types: transfers of finite types, sums, dependent sums, injections; (b) residue sums, monotone (accepted design) |
| 3.12 | PressureLawsAndTaggedPackets §1.6 | yes | yes | ports, reads, tests, pull-back, shift, determination at depths ≥ d, Can, ≤ |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (a) small types: transfers of finite types, sums, dependent sums, injections; (b) residue sums, monotone (accepted design) |
| 4.14 | GlobalAndLocalRegisters §1.2 | yes | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 4.15 | GlobalAndLocalRegisters §1.2 | yes | yes | (a) qualified tests: 0 and exact tests qualified, closed under sums, pull-backs, shifts; (d) admits(book, v) |
| 4.15 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) with |s_i| ≤ 1 |
| 4.15 | SimultaneousFeasibilityOfPrices §1.21 | yes | yes | stitching: generators, 0, sums, smaller tests; (a)–(f), (f) the left rule |
| 4.15 | SimultaneousFeasibilityOfPrices §2.10 | yes | yes | (a) tapes, scene, step, play, tap, ⊔; (b) order and clamps; (c) stitching facts; (d) fares under LocalCore and Invariant; (f) clamps of taps |
| 4.15 | ActivationOfProjectedProducts §2.3 | yes | yes | (d) stitching for tests on any type at any ports; passage to larger X, Y, pull-backs, shifts, sums, smaller tests |
| 4.15 | PressureLawsAndTaggedPackets §1.6 | yes | yes | ports, reads, tests, pull-back, shift, determination at depths ≥ d, Can, ≤ |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 4.15 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | (a) R_G, val, comparison through values; (b) res, 0 off the moderate elements, res(−x) = −res x for all x (accepted design) |
| 4.16 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes | (a) reindexings, (b) Invariant, (c) LocalCore: zero, stitch, cold scaling, (d) Local(p, c, err) with |s_i| ≤ 1 |
| 4.16 | SimultaneousFeasibilityOfPrices §2.10 | yes | yes | (a) tapes, scene, step, play, tap, ⊔; (b) order and clamps; (c) stitching facts; (d) fares under LocalCore and Invariant; (f) clamps of taps |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded and additive tests; (o): transitivity, 0 ≤ T, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff determined, constant pull-backs, ex(d, id) additive, closure of additive tests |
| 4.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny with closure (accepted design) |
| 4.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | (a) R_G, val, comparison through values; (b) res, 0 off the moderate elements, res(−x) = −res x for all x (accepted design) |

## Verified sound

- Read whole: the README (598 lines; 16 sections, 16 needs lines, 4 Dependencies paragraphs, the Conventions with (S1)–(S3), (R1), (R2) and the conventions with witnesses) and `Suggested.lean` (55 lines, 0 declarations).
- Library: the 17 files of FQ/Press were read line by line this round and each statement of the README compared with the declaration at its locator: hypotheses and conclusions agree for all sixteen sections (among them Scan.gap with no sign condition on a, Record.stitch with the third reel on any stage and mode, Slab.push without d ≥ 0, Song.triangle, restrict, augment, dpi and tern with the hypotheses of 4.16(a)–(e)); span, local_pair and local_many assume Local, respectively LocalCore, at one context only, as 2.5(a) and 2.8(e) say; the proof of Song.tiny reaches gross(t) ≤ gross(u) + res(d)·rate before it uses tininess, as 4.15 says of (d). No file has sorry, axiom or native_decide.
- Supplier citations: 107 rows above, all found, all stating what is used; besides them the comparisons (SimultaneousFeasibilityOfPrices §§5.18(b), 5.18(c), 5.19; PressureLawsAndTaggedPacketsPartIV §1.1(e)–(f); the section PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding; GlobalAndLocalRegisters §§3.9, 3.10, 5.15(d)) and both translation tables of the Conventions, row by row.
- Checks: 44 evaluated against the statements of their sections; none false, none vacuous; the negative controls (a = M in 1.1, an auxiliary slot in 1.3, the table −1 in 2.5, s₁ < s₂ in 3.9, late(x, Γ) in 3.11, d = Γ in 4.15) fail as claimed.
- Locators: OAI26TSF, 11 verified at the printed pages 277–284 (Section 10.2.1; Definitions 10.12, 10.13, 10.15, 10.16; the four laws and the readiness rule; Section 10.2.2; Theorem 10.14; Section 10.2.3 with deletion, substitution, the addition of arrows and subadditivity). OAI26lib: every declaration name of the 16 Locators lines found in its file.
- Pinned declarations: `Finset.induction_on` (Mathlib/Data/Finset/Insert.lean), `AddCommGroup`, `AddMonoidHom` exist at the pin.
- Ownership: no roadmap on main or at an open head has a dawn test, projections of contexts, marginal reads, admissible links of beds or flat beds (searched by object); the later parts of the family exist as packages on the board; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmaps and TateShafarevichFiniteness is on main. No supplier addition is made and none is needed: no gap, no "must provide".
- Policy: the pull request changes only the package's folder; no pull-request number, process narrative, machine path, extraction line number, `lemma`, `set_option` or algorithm in the README or the Lean file.
- Beyond the filed text, each checked above: 2.8(e) and 4.15(d) as stated clauses, the names (R1) and (R2), the conventions with witnesses, the Checks beyond the three filed, the comparisons of 2.5, 2.7 and 3.9, the clause on SimultaneousFeasibilityOfPrices §5.19 in the comparison of 4.16, and "using an independent copy of y" in item 8 of the relation to the manuscript (OAI26TSF p. 284).
- Filed text: 17 sections compared, with the scope, status, ownership and notation paragraphs and (S1)–(S3); departures: none. Statements, hypotheses and statuses are as filed in board issue 41568; the filed letter h of §16(e) is k; the filed locators of the later parts are carried since the repair; one clause letter of a supplier citation differs (N01).

## Not verifiable

- Nothing of the library was built; "closed term" was checked as the absence of sorry, axiom and native_decide in the files read.
- The three parts of the HyperfiniteLengthCategories family are accepted designs on the board: their section numbers can still change before they reach the roadmap repository, and no tool resolves the 40 citations of them meanwhile.
- What "Downstream consumers" says GlobalAndLocalRegistersPartIV and GlobalAndLocalRegistersPartV use: those parts have filed targets only.
- That signing the citations of that family makes the section check refuse them (the reason given for leaving pass a's N01) was not reproduced, this pass being read-only; the present form passes the check.
- No Lean was elaborated: the file has no declaration.

## Source issues

- none

## For the human reviewers

- **Licence.** The sources' repository carries the Apache License 2.0 with the copyright line of its appendix not filled in (filed text, board issue 41568). The README restates 17 Lean files in prose; `Suggested.lean` adapts no declaration.
- **Arrangement.** Sections 1.1–4.16 correspond one to one, in order, to the 17 files of the library folder FQ/Press, as the filed text prescribes; the layers are the README's own.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c4ae7b42433d2649e6248bb1a0943fc150c2aeb8", "job": "RT-GlobalAndLocalRegistersPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
