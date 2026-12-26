<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46352#issuecomment-8090847299 -->
Review (claude) of 022ee40

Verdict: accepted

**Source independence:** 26 passages compared with 2 sources (17 library files against 1.1–4.16, 9 manuscript passages against 2.7, 2.8, 3.9, 3.12, 3.13, 4.15, 4.16 and the closing section), none shared: the README states in prose what the library states in Lean and restates the manuscript's definitions in its own words; largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (the file list of FQ/Press) and OAI26TSF §10.2: the four layers are the roadmap's own, the sixteen sections correspond one to one to the library's files, in an order the `*Needs:*` lines force except at three places (see `## For the human reviewers`).

**Research link:** the deletion and substitution inequalities (4.16) and the entropy of exact reads (2.7, 2.8) are the laws of test values from which OpenAI (2026), OAI26TSF §§10.2.1–10.2.3, constructs the categories of its Theorem 10.14; the README's closing section and OAI26TSF pp. 277–284, both read.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by…", meets the tests of published mathematics, personal mathematics and importance and fit: all headlines are carried by openai/math, lean/OAI/NumberTheory/EllipticRank/FQ/Press at commit 25d68c0 (17 files read), unrefereed. Field: mathematics (order inequalities in a nonstandard residue field, toward arithmetic of elliptic curves). Source author OpenAI; no match with the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every statement of 1.1–4.16 was compared with the declaration it names in the formal library (all seventeen files of the press and the file of the stitching rules were read), the nine manuscript locators were checked on their printed pages, every supplier section cited on a `*Needs:*` line was opened and states what is used, and `Suggested.lean` elaborates with no message. There are three small corrections and two format notes, none blocking; the main one is that the three HyperfiniteLengthCategories roadmaps are cited without a section sign because they exist only as accepted designs on the board.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by…", meets the tests of published mathematics, personal mathematics and importance and fit: all headlines are carried by openai/math, lean/OAI/NumberTheory/EllipticRank/FQ/Press at commit 25d68c0 (17 files read), unrefereed. Field: mathematics (order inequalities in a nonstandard residue field, toward arithmetic of elliptic curves). Source author OpenAI; no match with the pull request's author.

Source independence: 26 passages compared with 2 sources (17 library files against 1.1–4.16, 9 manuscript passages against 2.7, 2.8, 3.9, 3.12, 3.13, 4.15, 4.16 and the closing section), none shared: the README states in prose what the library states in Lean and restates the manuscript's definitions in its own words; largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (the file list of FQ/Press) and OAI26TSF §10.2: the four layers are the roadmap's own, the sixteen sections correspond one to one to the library's files, in an order the `*Needs:*` lines force except at three places (see `## For the human reviewers`).

Research link: the deletion and substitution inequalities (4.16) and the entropy of exact reads (2.7, 2.8) are the laws of test values from which OpenAI (2026), OAI26TSF §§10.2.1–10.2.3, constructs the categories of its Theorem 10.14; the README's closing section and OAI26TSF pp. 277–284, both read.

## C01 — The thirty-five citations of the three HyperfiniteLengthCategories roadmaps on `*Needs:*` lines and in the Dependencies paragraphs carry no section sign, and no tool can resolve them

A reader of a `*Needs:*` line such as that of 1.1 (line 74) sees `HyperfiniteLengthCategoriesPartII 2.6` beside `GlobalAndLocalRegisters §§2.5 and 2.6` and cannot tell why the two are written differently; and this roadmap has its own sections 1.1, 1.2, 1.4, 2.6 and 2.7, the very numbers cited of Parts II and V. The reason is that HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV are neither on main nor in an open pull request: they are accepted designs on the board (`packages/HyperfiniteLengthCategories/design/README.md` and its two siblings), earlier in the merge order. I rewrote the thirty-five citations with a sign on a copy and ran the section check on it: every one of them is then reported as naming no roadmap, and the dependency check counts the same 802 edges with and without the signs. So the unsigned form changes no edge today, and hides only that the suppliers are not yet readable by the tools. I opened each cited section in the board designs and each exists under the id cited and states what is used (the table under `## Verified sound`).

The smallest change, when the three roadmaps have pull requests: write each citation with its sign (`HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 2.6`), as the house style asks and as the Conventions table of this README already does. Until then the text is true as it stands; the port should not precede those three roadmaps.

## C02 — The Summary's sentence on shifts omits that u is a good test

The Summary (line 8) says "if t ≤ u shifted by a moderate d ≥ 0, then price(t) ≤ price(u) + res(d)·rate(x)" after introducing only "a good test t". Statement 4.15(d) (line 450) asks that t and u both be good, and the library's proof uses the record of play(u), which needs u good (OAI26lib FP/Tempo.lean, `Song.tiny`, hypothesis `k : u.Good`). A reader of the Summary alone would take u to be any test. Write "for good tests t and u on a bed x: …; if t ≤ u shifted by a moderate d ≥ 0, then …".

## C03 — The third Check of 1.4 cites a Check of GlobalAndLocalRegisters that is about another query

The Check "The lower bound needs no window" (line 146) says that Blanket forces p(c, none, 0, 0) = 0 for a one-slot context c, and cites "GlobalAndLocalRegisters §1.3, Checks". The Check there ("The empty query") treats the query with the empty context. The statement here is true, and what gives it is GlobalAndLocalRegisters §1.3(b): |quote(u)(w)| ≤ d·M^20 with d the largest of 0, the absolute values of the starts and the depths of the reads, which is 0 for starts 0 and the test 0 on any context. Cite §1.3(b).

## N01 — The module docstring of `Suggested.lean` counts five headline theorems and the Summary lists four

The docstring separates the entropy bounds (2.7(b)) from subadditivity (2.8(d), 2.8(e)); the Summary puts both under "Entropy". One count in both places would let a reader match them.

## N02 — "the section … that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding" (comparison of 4.16, line 497) describes a change, not a place

At the head of the open pull request that carries it, that section is EntropyAndSourceCoding §1.4, "Entropy of products of independent labels in groups"; once it is on main, cite it by that id. The three inequalities the comparison draws from it are correct: with the additive form H(X) + H(φ(Z) + W) ≤ H(X + Z) + H(W − φ(X)) and (X, Z, W, φ) = (−Y, f(X), 0, ψ) one gets H(Y) + H(ψ(f(X))) ≤ H(Y − f(X)) + H(ψ(Y)); with the second statement, B = 0 and −f(X) as last label, H(ψ(Y − f(X))) + H(Y) ≤ H(ψ(Y)) + H(Y − f(X)).

## Verified sound

**Elaboration.** `lake env lean` on `packages/GlobalAndLocalRegistersPartIII/Suggested.lean`, run from the content checkout at the pins: exit 0, no message (no `sorry` warning either: the file declares nothing). Its one import, `Mathlib.Algebra.Group.Hom.Defs`, exists at the pin. No `set_option`, no sorry'd data, no declaration; so there was no `#check @name` to run and no one-tactic probe to make (0 sorried theorems).

**Headline theorems and padding.** Headlines from the Summary: (1) 0 ≤ h(f) ≤ rate(c) with equality for injective f, and subadditivity in the residue and at one table (2.7(b), 2.8(d), 2.8(e)); (2) invariance of prices under shifts and the moderate-shift inequality (4.15(b), (d)); (3) deleting an input (4.16(a)); (4) substitution (4.16(d), (e)). None is statable at the pins, and the module docstring names each with what it lacks. I checked the reason against the suppliers as they are now: the carriers (tests with depths and the relation Can; contexts, tables and their laws; the internal universe, R_G and res; observers; inputs) are stated by roadmaps none of which is on main, and the pinned Tau Ceti has none of them (its `TauCeti.labelEntropy` is the Shannon entropy of a label under a measure). The one-table form 2.8(e) would need contexts, tests, Can, stitching and tables encoded in the file: the long ad hoc encoding the rules exclude. Nothing is padding.

**Backticked names.** The README's only backticked identifiers are Mathlib's: `Finset.induction_on` (Mathlib/Data/Finset/Insert.lean, present), `AddCommGroup`, `AddMonoidHom`, `Function.LeftInverse`. No name is presented as this roadmap's own; the library's names are in plain type, as the Conventions say.

**Sources: the sample, and beyond it.** All fifteen sampled targets (1.1–1.4, 2.6–2.8, 3.9–3.13, 4.14–4.16) and 2.5 as well were compared with the library file each names, declaration by declaration; every name on the sixteen `Locators:` lines is declared in the file cited, and each statement has the hypotheses of its declaration. Points where a plausible slip would show, and what the file has:

- 2.6(c): x and y at one mode v, q at any stage and mode (FP/Record.lean, `Record.stitch`, with `p : Reel e v'`); the window is that of c.
- 2.7(b): the last inequality holds for all moderate a ≤ b with no sign condition (FP/Scan.lean, `Scan.gap`); the hot bound needs a ≥ 0 (`Scan.cool`); the injective formula holds for every moderate a (`Scan.step_like`).
- 2.8(e) and 2.5(a) are the private lemmas `local_many`, `local_pair` (FP/Marginal.lean) and `span` (FP/Fare.lean), under LocalCore, respectively Local, alone, as stated.
- 3.10(c): B ≤ −H + d and d ≥ 0 (FP/Stitch.lean, `Slab.wall`); 3.10(d): no sign condition on d, f timely, max K B − d ≤ −H (`Slab.push`); the rules left and carry are `Test.Stitch.left` and `Test.Stitch.carry` of ER/LEX/Stitch.lean, whose inductive definition is the one SimultaneousFeasibilityOfPrices §1.21 states.
- 3.12(c): the face identity needs x and y ready (`Link.aspect_price`); 3.13: products of admissible components need I small and x ready (`Link.sink_pi`).
- 4.15(d): `Song.tiny` obtains gross(t) ≤ gross(u) + res(d)·rate(x) from the record of the cold step at d, using only that d is moderate, and then sets res(d) = 0; so (d) is what that proof establishes, as the README says.
- 4.16(a): `Song.triangle` assumes x ready; 4.16(e): `Song.tern` assumes the three links admissible and y flat, and its pairing is pair(pair(h, g), pair(0, f)).
- The eighteen files contain no `sorry`, `axiom` or `native_decide` (searched).

Manuscript (OAI26TSF), read on the printed pages: Section 10.2.1 (p. 277), Definition 10.12 (p. 278), the four laws (pp. 278–279) with the readiness rule as law 3 (p. 279), Definition 10.13 (p. 279), Section 10.2.2 (p. 279), Theorem 10.14 (p. 280), Definitions 10.15 and 10.16 (p. 281), Section 10.2.3 with deletion, the triangular inequality and substitution (p. 283), the addition of arrows and subadditivity of entropy (p. 284). The printed page numbers agree with the page positions on pp. 277–285. The eight differences of the closing section each describe the manuscript correctly (two signs in Definitions 10.13 and 10.16, an endpoint rule, an equality with an argument by secant slopes, an independent copy in the addition of arrows).

**Adversarial pass.** Model used for the price rows: independent uniform bits, fare = ∫ (entropy of what the starts and reads at depths ≥ τ determine) dτ measured from depth 0, so that step(a) costs a·rate and a cold tap a·H(f).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (S1) | x moderate, \|x\| ≤ g^n, g = v(G) ≥ 2 | 1 ≺_g Γ means Γ ≼_g 1 fails, so Γ > g^(n+k) for all k; Γ ≤ Γ^64 ≤ M; \|x\|·g^k < M; k = 0: \|x\| < M | holds | none |
| (S3) | depth = 2A | \|depth\| ≤ 2¹·A; A ≺ J at g = 2 means J > 2^n·A for all n; depth < J | holds | none |
| (R1) | t additive, φ, ψ with t∘φ, t∘ψ ≤ S | t∘(φ−ψ) ≤ t∘φ + t∘ψ ≤ S; t∘(−ψ) ≤ t∘0 + t∘ψ ≤ S; φ+ψ = φ−(−ψ) | holds | none |
| twist sign | ℤ/3, f = id, (1, 2) | 2 − 1 = 1; other sign 2 | pinned | none |
| 1.1(c), junk value | constant reader M | eval = M, not moderate; res(M) = 0 by the definition of res off the moderate elements | Check true | none |
| 1.1, On(false) | any needed t | GlobalAndLocalRegisters §2.6(b) gives w with Done(t, w) | Check true | none |
| 1.3 | empty stage; a slot aux(a) | no slot to fit: window iff some menu has Prices; aux(a) ≠ key(t) | Checks true | none |
| 1.4, third Check | one-slot c, starts 0, test 0 | d = 0, \|quote\| ≤ 0·M^20 = 0; monotonicity gives rate ≥ 0 | true | C03 |
| 2.5(a) | a = 0; table −1 on one-slot contexts, 0 elsewhere, c with two slots, err = 2, a = −1 | \|fare\| ≤ 0; rates −1, −1; Local: 0 ≤ −s₁ − s₂ + 2 for \|s_i\| ≤ 1; centre (−1)(−2) = 2; \|0 − 2\| = 2 ≤ 1·2 | holds; Check true | none |
| 2.7(b) | one bit, injective f; a = −1, 0, 1, 2; constant f | fares 0, 0, ρ, 2ρ = res(max(a,0))·ρ; h(const) = 0 | holds | none |
| 2.7(b), gap | cold model, a ≤ b of any sign | a·h − max(a,0)·h = min(a,0)·h, nondecreasing as h ≥ 0 | holds | none |
| 2.8(d), (e) | s = ∅; y = z = x; two bits x = (y, z) | h(x) ≤ 0; h ≤ 2h; 2 ≤ 1 + 1 | holds | none |
| 3.9(a) | ℤ/4, code = b₁ + 2b₂, starts s₁ < s₂ | (1, 1) and (0, 1) agree at depths ≥ s₂; differences 0 and 3 have high digits 0 and 1 | additive iff s₁ ≥ s₂ | none |
| 3.9, comparison | sym_i∘cast additive | (s_i, φ_i(y − y′)) = φ_i(y) − φ_i(y′), determined at depth s_i | additive for all starts | none |
| 3.10(a) | one binary slot, start −H < 0 | no read at depth ≥ H: every pair agrees, id not determined | Check true | none |
| 3.12(b), 3.13 | f = 0; empty product | h(mix 0) = h(code_y) = rate(y); one-point symbols, h = 0 ≤ 0 | Checks true | none |
| 4.14(b) | one bit, start s, t = ex(D, id) | gross(0) = s; price = max(s, D) − s ≥ 0 | holds | none |
| 4.15(b) | shift by d | max(s + d, D + d) = max(s, D) + d; price unchanged | holds | none |
| 4.15(d) | D_t ≤ D_u + d; s = 0, u = ex(0, id), t = ex(1, id), d = 1; d = Γ | max(s, D_u + d) − s ≤ max(s, D_u) − s + d; ρ ≤ 0 + ρ; res(Γ) = 0 would give ρ ≤ 0 | holds, sharp; moderate d needed | none |
| 4.16(a) | bits a, b; t = ex(D, a + b), u = ex(E, b); starts (0, 0), then (0, 5) with D = 1, E = 6 | D + E ≤ D + E; 1 + 1 ≤ 7 − 5 = 2 | holds, with equality | none |
| 4.16(c) | t = ex(D, id), f = id, starts s_x ≥ s_y | gross = s_x + D (both for D ≥ s_x and s_y < D < s_x), baseline s_x + s_y, price D − s_y = price(t) | holds, with equality | none |
| 4.16(d) | f = id, t = ex(D, id); s_x ≥ s_y; then s_x = 0, s_y = 5, D = 5 | max(s_x, D) − s_x ≤ max(s_y, D) − s_y; untimely case 5 > 0 | holds; timeliness is what excludes the second case | none |
| 4.16(e) | s = pair(pair(k, g), pair(0, f)) | (0, f) − (k, g) = (−k, f − g); (f − g) − (−k) = f − g + k; g = k gives f | holds | none |

Context (step 2): the README carries every hypothesis in the sentence; `Suggested.lean` has no `variable` block.

**Supplier citations.** GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, ActivationOfProjectedProducts, PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV were read at the heads of the open pull requests that add them; the three HyperfiniteLengthCategories roadmaps in their accepted designs on the board (C01).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §§2.5 and 2.6 | yes | yes | needed tickets, Done, the empty menu's ticket needed; (b) a world with Done; (c) the evaluation rule |
| 1.1 | HyperfiniteLengthCategories 2.5, 4.9 | yes (board design) | yes | transfer; plots |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6, 2.7, 4.10, 4.11, 4.12 | yes (board design) | yes | 1.1(a) the four relations; 1.2(b) v(G) ≥ 2, (d) moderate and tiny; 2.6(a) x ≤ y iff val x ≤ₐ val y, (b) res, 0 off the moderate elements, res(−x) = −res x for all x; 2.7(b) lifts; 4.11(d); 4.12(a)–(b) |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.1, 1.2, 1.4 | yes (board design) | yes | 1.1(b) Read; 1.2(d) ready; 1.4(a) legal, (b) linear, (c) bounded readers, an internal predicate, (e) blends |
| 1.2 | GlobalAndLocalRegisters §2.5 | yes | yes | 1 ≤ A ≺ J |
| 1.2 | SimultaneousFeasibilityOfPrices §§1.1, 1.2 and 1.7 | yes | yes | 1.2(b) depths, Fits; 1.7(a) good: Fits_M and depth ≤ J |
| 1.2 | HyperfiniteLengthCategories 2.5, 3.6; HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.7, 4.12 | yes (board design) | yes | 3.6(c) internal finiteness; 2.7(d) small; 4.12(a) transfers of finite types, dependent sums |
| 1.3 | GlobalAndLocalRegisters §§1.3, 2.5 and 2.6 | yes | yes | requested tickets (menu tickets always); good worlds |
| 1.3 | SimultaneousFeasibilityOfPrices §§1.3 and 1.7 | yes | yes | 1.7(a) fitting: at most M^5 slots; (c) Prices gives Local(p, c, 1/M); (h) Holds of menu(m) |
| 1.3 | HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1, 1.2 | yes (board design) | yes | |
| 1.4 | GlobalAndLocalRegisters §1.3 | yes | yes | (a) Blanket at every world; (b) quotes capped |
| 1.4 | SimultaneousFeasibilityOfPrices §§1.1, 1.3 and 1.7 | yes | yes | 1.1(d) rate_p; 1.3(c) zero law; 1.7(c) rkey ≤ vol |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (o) 0 ≤ T |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6, 4.12; HyperfiniteLengthCategoriesPartV 1.4 | yes (board design) | yes | |
| 2.5 | GlobalAndLocalRegisters §§1.2, 1.3 and 2.5 | yes | yes | 1.2(a) qualified, (d) admits |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.3, 1.7 and 2.10 | yes | yes | 1.3(d) Local: p(c, none, s, 0) ≤ Σ s_i·rate + err for \|s_i\| ≤ 1; 2.10(b) clamps, (c) steps stitch for e ≤ a + b, (d) cold scaling, monotone fares |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6 | yes (board design) | yes | |
| 2.6 | GlobalAndLocalRegisters §§1.2, 1.3, 2.5 and 2.6 | yes | yes | add(j) requested when its tests are qualified |
| 2.6 | SimultaneousFeasibilityOfPrices §§1.4, 1.7, 2.9 and 2.10 | yes | yes | 1.7(g) joints and Adds; 2.9(b) Same and equal costs, (c) piles |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1, 1.2 | yes (board design) | yes | |
| 2.7 | GlobalAndLocalRegisters §1.2 | yes | yes | exact tests qualified |
| 2.7 | SimultaneousFeasibilityOfPrices §§1.21 and 2.10 | yes | yes | 2.10(c) 0 and tap stitch to tap; (d) fare(none, tap(a, f)) = a·ent for a ≥ 0; (f) clamps of taps |
| 2.7 | ActivationOfProjectedProducts §2.3 | yes | yes | (d): the same relation (any second test), passage to larger tests, pull-backs, shifts, sums |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (o) |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | res(b − a) = res b − res a |
| 2.8 | SimultaneousFeasibilityOfPrices §§1.1, 1.3, 1.21, 2.9 and 2.10 | yes | yes | 1.3(a) reindexings, (c) stitch law; 2.9(d) taps along reindexings and through a factor; 2.10(c) taps of f and g stitch to the tap of (f, g) |
| 2.8 | ActivationOfProjectedProducts §2.3; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | |
| 2.8 | HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | |
| 3.9 | SimultaneousFeasibilityOfPrices §§1.1 and 2.10 | yes | yes | 1.1(c) reveals(s) = Σ ex(s_i, sym_i); 2.10(a) tapes, play |
| 3.9 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | additive: t∘(y − y′) ≤ t∘pr₁ + t∘pr₂; closure in (o) |
| 3.10 | SimultaneousFeasibilityOfPrices §§1.21 and 2.10 | yes | yes | 1.21(f) the left rule; 2.10(b) |
| 3.10 | ActivationOfProjectedProducts §2.3; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | |
| 3.11 | HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.2, 3.8, 4.12 | yes (board design) | yes | 3.8(c) a legal moderate family has a moderate bound |
| 3.12 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | constant pull-backs lie below every test |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §1.1; HyperfiniteLengthCategoriesPartII 4.12 | yes; yes (board design) | yes | 4.12(b) Σ monotone on legal families |
| 4.14 | GlobalAndLocalRegisters §1.2; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | boundedness passes to pull-backs and sums |
| 4.15 | GlobalAndLocalRegisters §1.2 | yes | yes | shifts of qualified tests |
| 4.15 | SimultaneousFeasibilityOfPrices §§1.3, 1.21 and 2.10; ActivationOfProjectedProducts §2.3 | yes | yes | |
| 4.15 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | T ≤ T shifted by x ≥ 0 |
| 4.15 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | |
| 4.16 | SimultaneousFeasibilityOfPrices §§1.3 and 2.10; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | |
| 4.16 | HyperfiniteLengthCategoriesPartII 1.2, 2.6 | yes (board design) | yes | |

No section relies on something named only in prose: (S1)–(S3), (R1) and (R2) are proved in the Conventions from cited clauses, and each `*Needs:*` line lists the sections its route and Checks use.

**Dependency check.**

```text
depcheck: 154 roadmaps, 802 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. GlobalAndLocalRegistersPartIII stands right after GlobalAndLocalRegisters in the merge order; the three HyperfiniteLengthCategories roadmaps, SimultaneousFeasibilityOfPrices, ActivationOfProjectedProducts, PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV are earlier. None of the roadmaps that may not be cited as suppliers is cited. GlobalAndLocalRegistersPartII, PartIV and PartV, later targets of the board, are named only as consumers and in the scope section, without a `*Needs:*` edge.

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; PressureLawsAndTaggedPacketsPartIV; ActivationOfProjectedProducts; PressureLawsAndTaggedPackets
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(The pull-request numbers and heads the check prints are left out here.) See C01 for what the check does not see.

**Duplication audit.** By object: residue reads of bounded readers, stages and windows, rates, fares and records, the entropy h_ω, projections and marginals, variables with an additive start test, beds, links, admissible links, flat beds, prices of tests on beds. None is stated by Mathlib or the pinned Tau Ceti. Among roadmaps the nearest objects are the entropy reader of a bundle and the namings of GlobalAndLocalRegisters §§3.9–3.10 (one table, additive decoding), cold subadditivity and substitution at a sound wallet of SimultaneousFeasibilityOfPrices §§5.18–5.19, and the flow costs of PressureLawsAndTaggedPacketsPartIV §1.1(e)–(f); each is a different object, and the README names each as a comparison and uses none. Stitching is stated twice among the suppliers (SimultaneousFeasibilityOfPrices §1.21 and ActivationOfProjectedProducts §2.3(d)); §1.21 itself says that it belongs in the latter, and this roadmap restates neither. `additions.json` is empty and the package changes no supplier. The overlap facts list no pull request changing this roadmap, no dropped id and no second copy.

Overlap check: read GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, ActivationOfProjectedProducts; nothing shared (frames, inputs and the evaluation rule: GlobalAndLocalRegisters; contexts, tables, tapes and stitching: SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts; the prices in the residue: this roadmap).

**Completeness.** Sixteen numbered sections in four layers, each with its hypotheses in the statement, a locator, a `*Needs:*` line, a status and Checks; every layer has its dependencies. All 44 Checks were evaluated (the rows above give those with a value that could fail); each is true and each tells the stated object from a named wrong one. The organisation: the layers are named by their mathematics and the README does not say it follows a source.

Downstream use: substitution, 4.16(d) (GlobalAndLocalRegistersPartIV uses it), 9 clauses: input z → GlobalAndLocalRegisters §2.5; eye ω → GlobalAndLocalRegisters Conventions and HyperfiniteLengthCategoriesPartV §1.2; beds x, y → 3.11 on 3.9; mode v → 1.2(a); f admissible → 3.12(b) (ready 3.11, timely 3.9(a), h(mix f) 2.7(a), rate 1.4(b)); t good → 4.14(a) (additive and bounded: PressureLawsAndTaggedPacketsPartIV §1.1; qualified: GlobalAndLocalRegisters §1.2; moderate: HyperfiniteLengthCategoriesPartII §1.2); t∘f → 4.14(a); price → 4.14(a) through 2.5(b) and 1.1(a); ≤ in R_G → HyperfiniteLengthCategoriesPartII §2.6.
Downstream use: deleting an input, 4.16(a), 7 clauses: z, ω, beds, mode as above; x ready → 3.11; t good on x ⊔ y and u good on y → 3.11, 4.14(a); ι₁ and snd → 3.12(a); t + u∘snd → 4.14(a); prices → 4.14(a).
Downstream use: entropy bounds and subadditivity, 2.7(b) and 2.8(d) (GlobalAndLocalRegistersPartV uses them), 6 clauses: z, ω as above; sound stage c → 1.2(c); exact reads → 2.7(a); h → 2.7(a) through 2.5(b); rate(c) → 1.4(b); small family and residue sum → HyperfiniteLengthCategoriesPartII §§2.7(d), 4.12(b).
In Lean none of the three is statable at the pins (above), so no trial statement was written.

**Other points.** `metadata.toml` has `topic = "math.NT"` and `core = true`, as the base roadmap has. `sources.toml` records both cited works, with no local path; its `cited_for` lists agree with the README's locators. No machine path, pull-request number or date of work in the README or the Lean file.

Filed text: 19 sections compared (scope with statuses and suppliers, notation with (S1)–(S3), §§1–17); departures: none. Every filed statement is carried with its hypotheses and its status T1; §16(e) writes k for the filed h. The suppliers' family numbers are translated to their section ids by the table in the Conventions, and I checked the translation on each cited clause. Beyond the filed text the package has 2.8(e), 4.15(d), the Checks, the witnesses of the conventions and four further comparisons; each was verified above.

## Not verifiable

- The formal development was read, not built: that each cited declaration type-checks rests on the source's own claim. The README says the same ("consulted as text").
- The sentence of the 4.16 comparison that calls H(a(X)) + H(c(Y)) ≤ H(a(X) + b(Y), c(Y)) "the first step in the route" of a section of EntropyAndSourceCoding: I checked that the inequality is true (chain rule, then conditioning on Y), not where that route places it.
- The homonyms listed under "Words with other meanings" in roadmaps other than the suppliers (the press of SimultaneousFeasibilityOfPricesPartIV, the eye of RestrictionSpacesOfStations, the links of KirbyCalculus and the like) were not each opened; they are not needs.

## Source issues

- none

## For the human reviewers

- **Arrangement.** Sections 1.1–4.16 correspond one to one, in order, to the seventeen files of the library's folder FQ/Press (Project and Marginal together are 2.8), as the filed text of board issue 41568 specifies. The repository is Apache-2.0. The `*Needs:*` lines leave the order free only for 1.1 against 1.2, for 3.9–3.10 and for 3.13 against 4.14–4.15.
- **Suppliers not yet in the content repository.** HyperfiniteLengthCategories and its Parts II and V exist only as accepted designs on the board; 35 citations rest on them (C01).
- **Licence.** Both sources are in openai/math under Apache-2.0; the manifest records the host as an author's page. The manuscript is machine-written and unrefereed, as the README says.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "022ee40fb526710b1ae3fdc3bc71c06b4c8bbbca", "job": "REV-PKG-GlobalAndLocalRegistersPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
