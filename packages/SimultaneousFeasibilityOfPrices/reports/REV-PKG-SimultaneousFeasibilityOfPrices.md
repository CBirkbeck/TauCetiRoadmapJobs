<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45183#issuecomment-8063371082 -->
Review (claude) of a8148fb

Verdict: accepted

**Source independence:** 109 passages compared with 3 sources (some 92 docstrings of OAI26lib in LEX/Stitch, Gems/Laws, Inv/Block, Bundle, Palette, Contract, Scale, Spacing, Wallet, Bank, Book, Probe, Atom, Game/Sep, Play, Draft and Price/Risk against the whole README; 14 passages of OAI26TSF pp. 237–243 and 246–248 against 1.1, 1.5, 3.12, 3.13, 4.17 and 5.18–5.20; 3 passages of Tao10 pp. 4, 5, 8 against 5.20), none shared beyond formulas and forced statements (longest common run 3 words, the opening of Layer 4 against a one-line docstring of Game/Play); largest share OAI26lib, 416 declaration names in 56 files against about 30 locators of OAI26TSF and 5 of Tao10; contents compared with the file tree of OAI26lib: independent (sections merge one to ten files, five files are split across two sections, and the order is forced by the needs lines 1.1 → 1.2 → 1.3 → 1.4 → 1.6 → 1.7 → 2.8 → 2.9 → 2.10 → 3.11 → 3.12 → 5.18 → 5.19 → 5.20 and 1.7 → 4.14 → 4.15 → 4.17).

**Research link:** The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026) on Tate–Shafarevich groups; its discrepancy adapts the Ruzsa distance of Tao (2010); the separation step is the convex-set form of Gordan's alternative. Rests on the README (3.13, 4.16, 5.20) and on OAI26TSF pp. 238, 243 and 248 and Tao10 pp. 4 and 8, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, unrefereed), which carries every headline except the elementary 1.1(f). Field: mathematics (convex separation, finite combinatorics of price tables). Tao10, background only, read in arXiv v5. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no departure from the filed text. `Suggested.lean` elaborates with `sorry` as its only warning, the supplier addition elaborates when appended to its supplier, all 15 sampled sections agree with the formal library and the manuscript at their locators, and both dependency checks are clean. There are four small corrections and two format notes, none blocking; the port can apply them.

Source independence: 109 passages compared with 3 sources (some 92 docstrings of OAI26lib in LEX/Stitch, Gems/Laws, Inv/Block, Bundle, Palette, Contract, Scale, Spacing, Wallet, Bank, Book, Probe, Atom, Game/Sep, Play, Draft and Price/Risk against the whole README; 14 passages of OAI26TSF pp. 237–243 and 246–248 against 1.1, 1.5, 3.12, 3.13, 4.17 and 5.18–5.20; 3 passages of Tao10 pp. 4, 5, 8 against 5.20), none shared beyond formulas and forced statements (longest common run 3 words, the opening of Layer 4 against a one-line docstring of Game/Play); largest share OAI26lib, 416 declaration names in 56 files against about 30 locators of OAI26TSF and 5 of Tao10; contents compared with the file tree of OAI26lib: independent (sections merge one to ten files, five files are split across two sections, and the order is forced by the needs lines 1.1 → 1.2 → 1.3 → 1.4 → 1.6 → 1.7 → 2.8 → 2.9 → 2.10 → 3.11 → 3.12 → 5.18 → 5.19 → 5.20 and 1.7 → 4.14 → 4.15 → 4.17).

Research link: The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026) on Tate–Shafarevich groups; its discrepancy adapts the Ruzsa distance of Tao (2010); the separation step is the convex-set form of Gordan's alternative. Rests on the README (3.13, 4.16, 5.20) and on OAI26TSF pp. 238, 243 and 248 and Tao10 pp. 4 and 8, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, unrefereed), which carries every headline except the elementary 1.1(f). Field: mathematics (convex separation, finite combinatorics of price tables). Tao10, background only, read in arXiv v5. No cited author matches the pull request's author.

## C01 — The section ConvexAnalysisAndDuality §1.5 is added twice, by this package and by the open pull request of SimultaneousFeasibilityOfPricesPartII

Roadmap pull request 8496 adds `### 1.5 Alternatives for convex sets` to `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` (lines 239–279 at its head), with the same two statements as `additions/convex-set-alternatives.md`. The second to merge renumbers its addition and its citations. This roadmap cites its own unit and is earlier in the merge order, so nothing here depends on that pull request.

## C02 — Several roadmaps named in the present tense are, so far, only targets filed on the board

A reader who looks for the consumers of this roadmap finds no text for most of them. The Summary says the three end results "are reached through the realization theorem of SimultaneousArithmeticRealizationPartV"; Downstream consumers says that SimultaneousArithmeticRealization and its Part V, GlobalAndLocalRegisters and its Parts III–V, InterpolationAtRetainedPlaces and its Parts II and III, VerticalFluxReductionPartII and SimultaneousNearMinimizers "use" sections of this roadmap; Scope and ownership leaves the price inequality on stitched tests to ActivationOfProjectedProducts. None of these eleven names is on main, in an open roadmap pull request or in the merge order: each has only a filed target in the board's packages (SimultaneousArithmeticRealizationPartII is an open pull request, and Parts III and IV of it are in the merge order). The smallest change is a word: "planned" before these names, or "is to use" for "uses", in the Summary sentence, the three Downstream bullets and the stitching paragraph of Scope and ownership.

## C03 — The manifest's locator for OAI26lib omits LEX/Stitch, which 1.21 cites

`sources.toml` gives the locator of OAI26lib as "Gems (…); Inv (…); Inv/API; Inv/Game; Inv/Quote (…); Inv/Price", while the Locators line of 1.21 and the References entry cite `ER/LEX/Stitch.lean` (its eight declarations are there: I opened the file). Add "LEX/Stitch" to the locator string; `cited_for` already has "1.21".

## C04 — The Lean statement of 1.1(f) asks for a group structure that the statement and its route never use

`card_colour_le_of_injective` carries `[∀ c, AddCommGroup (A c)]`, and 1.1(f) says "a finite abelian group with at least two elements". The route of (f) counts the images of the projections e_c and uses only the element 0 of each A_c; the statement itself stresses that no additivity is asked of F. The statement is true as written. If the general form is wanted, `[∀ c, Zero (A c)]` and "a finite set with a chosen element 0 and at least two elements" would do; if the group is kept because 1.1(b) is the case A_c = ℤ/m, no change is needed.

## N01 — The needs line of 4.16 names the added section by layer and description, the rest of the text by its id

4.16 has "*Needs:* ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, which this roadmap adds)", while the Layer 4 Dependencies paragraph and the prose say "ConvexAnalysisAndDuality §1.5". Once the unit stands in the supplier, the needs line would read `ConvexAnalysisAndDuality §1.5` like the others.

## N02 — One line of `Suggested.lean` is longer than 100 characters

The field `coord_smul` of `Shape` (line 80) runs past the limit; break it after the binders.

## Verified sound

**Elaboration.** `lake env lean` on `packages/SimultaneousFeasibilityOfPrices/Suggested.lean` from the content checkout: exit 0, two warnings `declaration uses 'sorry'` (lines 85 and 102), nothing else. The supplier's `Suggested.lean` on main with `additions/convex-set-alternatives.lean` appended: exit 0, 0 errors, 50 `sorry` warnings, two of them the unit's. No `set_option`, no sorry'd data, no `lemma`, no `variable` block; the four elaborated signatures carry every binder (`1 < m`, the linear map, injectivity; `Finite S`, `Finite S'`, `AddCommGroup`, `Finite`, `Nontrivial`, injectivity, commutation).

**One-tactic probe, every sorried theorem.** `simp`, `rfl`, `infer_instance` and `exact Nat.card_le_card_of_injective _ hf` on both theorems of `Suggested.lean`, and `simp`, `rfl`, `infer_instance`, `aesop`, `simp_all`, `exact?` on both theorems of the unit: every attempt fails. Nothing is padding.

**Headline theorems.** From the Summary: reduction to books (4.14(d)), the threat of an unsolved book (4.17(d)), discrepancy through an execution (5.20(d)), counting (1.1(b), 1.1(f)). Counting is stated (`Shape.card_cell_le_of_injective`, `card_colour_le_of_injective`). The other three are named in the module docstring as not statable, each with what it lacks; the reason holds at the pins: neither Mathlib nor Tau Ceti has reads, tests or the relation Can (searched by object in the pinned Tau Ceti: no hit), and tables, tokens, palettes, the contract, wallets and books are built on them. The separation of 4.16 is stated in the unit.

**Names.** All 27 backticked names of the README resolve: the four of this roadmap are declared in `Suggested.lean`; the 23 library names were checked with `#check` at the pins (`Nat.card_fun` in Mathlib/SetTheory/Cardinal/Finite.lean, `Equiv.ofFiberEquiv` and `Equiv.ofFiberEquiv_map` in Mathlib/Logic/Equiv/Basic.lean, `Finset.expect` in Mathlib/Algebra/BigOperators/Expect.lean, `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed` in Mathlib/Analysis/LocallyConvex/Separation.lean, and the rest). `TauCeti.exists_forall_dual_pos_iff`, which the supplier's §1.4 names, is in TauCeti/Geometry/Convex/Cone/Alternative.lean.

**Sources, the seeded sample.** All 416 declaration names of the Locators lines exist in the files named (56 files of OAI26lib at commit 25d68c0). For the 15 sampled sections I read the definitions and statements themselves:

- 1.21: `Test.Stitch` with its four constructors and `up`, `pull`, `shift`, `tap`, `sum`, `of_mem`, `left` (OAI26lib LEX/Stitch.lean) are clauses (a)–(f) as written.
- 1.3: `Ctx.Reindex`, `Db.Invariant`, `Db.LocalCore` (zero, stitch, scale with k ≥ 0), `Db.Local` (Gems/Laws.lean).
- 1.4: `Block`, `prod`, `pi`, `noop`, `nil`, `copies`; `Bundle` with `turn`, `single`, `prod`, `pi`, `nil`, `fuse`, `stub`, `read`, `proj`; `Db.full`, `diff`, `proj`, `rebate`, `minusK`, `minusI`; `Fork.input`.
- 1.6 and 1.7: `Roll`, `Coupon`, `pad`, `ask`, `Palette` (ten laws); `Blanket`, `Prices`, `Cut`, `Trade` with `payout`, `payoff`, `Honest`, `Cap`, `Joint`, `Adds`, `Holds`, `Contract`, constants M^20, 1/M, M^5, G^3 included.
- 2.10: `unmix` and `LocalCore.dpi` with both hypotheses and a ≥ 0; `clamp_lower`, `clamp_upper`.
- 3.11 and 3.12: `Stamp`, `Port`, `W`, `tag`, `supply`, `wrate`, `werr`, `toll`, `Mask`, `Wallet`, `Bill`, `needs`, `Has`, `Move`, `Mint`, `quotes`; `blueprint`, `loss`, `fines`, `Production`, `Execution`, the twelve fields of `Sound`, the five of `Bank`.
- 3.13: `Palette.inventory`; OAI26TSF Theorem 9.9 and Definition 9.11 (p. 238), Definition 9.8 (p. 237), Q1–Q7 and H1–H5 (pp. 238–239), hypotheses on successive tests (p. 240), the constants of Section 9.2, the range [−M^10, M^10], H3, Q7, Definition 9.17 (pp. 242–243).
- 4.15 to 4.17: `Small`, `Probe`, `Trade.atom`, `Joint.part`, `atoms_card`; `frequencies`; `Blanket.ent` to `Blanket.payoff` (M^20, M^21, M^24), `Cap.bound` (M^4), `excess_low` (M^30), `Play`, `Threat`, `dual`, `round_dual` (M^32), `excess_eq`, `threat`; OAI26TSF Definitions 9.17–9.18.
- 5.18 to 5.20: `blank_bound`, `step_upper`, `step_range`, `tap_nn`, `tap_cool`, `tap_upper`, `ent_full`, `marginal`, `bound`; `exchange`, `contaminate`, `diff_lower`, `fog`, `ask`, `ask_pi`; `delta`, `risk`, `delta_nn`, `delta_ge`, `rebate_exchange` (l^2), `Execution.delta` (G^2); OAI26TSF (9.1) and Definitions 9.20–9.21 (p. 246), (9.2) and Definition 9.22 (p. 247), Definition 9.23 and the proof of (9.2) (p. 248); Definition 8.3 (p. 168); Tao10 (12) p. 4, Theorem 1.10 with (16) p. 5, Lemma 2.1 with its conditional form p. 8.

No locator was flagged by the author as unverified.

**Adversarial pass.**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b), `Shape.card_cell_le_of_injective` | two slots into one, m = 2; m = 1; m = 0 | 4 signals into 2: no injection; m = 1: groups of order 1, zero map injective, 2 > 0; m = 0: ℤ-rank, true | holds for m > 1 | none |
| 1.1(f), `card_colour_le_of_injective` | A_c trivial; colours c ≠ c′ with ℤ/2; F bijective | 1 ≤ 1 yet 2 > 1; F∘e_c = F ≠ 0 = e_c∘F; F⁻¹ commutes with e_c | hypotheses needed, as the Checks say | C04 (offer) |
| Conventions, scale witness | J = l = 2^30; J = 10^6 | 30·32 = 960, 960·32 = 30720, 30720·64 = 1966080 ≤ 2^30; 65536·19.93 ≈ 1.306·10^6 > 10^6 | true | none |
| 1.5, H = R^J | M = J = 2 | T = 4, F = 16, R = 256, R^2 = 65536 = 2^16 | true | none |
| 1.21 Check, depths add | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | a generator with non-constant map has d ≤ a, e ≤ b; "all reads above a + b are constant" passes to sums and to tests below a member | ex(a + b + 1, id) not stitched | none |
| 1.3 Check, k = 0 | reveals(0) + t retimed by 0 against reveals(0) | each ≤ the other, reveals(0) determining every map at depth 0 | value 0 | none |
| 1.7 Checks | s = ∅; reset(nil, nil) | zero table blanket iff every abs(rate(a)) ≤ 1/M; payout 1, slack(0) = 1/M | true | none |
| 2.10(b), clamp with probe reads | a hot tape with a probe read of depth ≤ a | Can holds for any read whose map the test determines at its depth, probes included (PressureLawsAndTaggedPackets §1.6) | scene(x) ≤ scene(step a) holds | none |
| 2.10 unmixing and its Check | f(u) = u₁, h = id, a > 0 | generators separating u₂ have depth ≤ 0 + (−a) < 0; target reads sym_d at 0 | not stitched without the second condition | none |
| 3.12 Checks | additive table; kernel and image rates | (n − 2)c + 2c − nc = 0; (wr − proj) + proj = wr | true | none |
| 4.14(c), (d) | d = 0, 1; s of M tickets | 1; n + 2 ≤ M + 2 ≤ M^2; M·X + 2 ≤ M^2·X; T·(M^2)^J = T^3; M·M^5 = M^6 ≤ T; M + 1 ≤ M^2 | true | none |
| 4.15(b) | atom counts | M^2 + M·M = 2M^2 ≤ M^3; reset atom 2M ≤ M^5 slots | true | none |
| 4.16 and the unit, statement (1) | {(−1, 0)}; {(−2, 1), (1, −2)}; ι empty | p = (0, 1), value 0, maximum of −p₁ is 0; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0; empty sum 0 ≠ 1 | holds; convexity and nonemptiness needed | none |
| Unit, statement (2) | segment (2, −1)–(−1, 2); {x₁ > 0} ∪ {(0, x₂) : x₂ ≥ 1} | values 3a − 1 and 2 − 3a, positive iff 1/3 < a < 2/3; a < 1 at (0, 1) and a = 1 on x₁ = 1 | holds; compactness needed | none |
| Unit, routes | chains of reals | (1): 0 ≤ u; g_i < 0 gives value u + 1 > u; g = 0 gives 0 < u ≤ 0. (2): v < 0, h = −f > −u > −v > 0 on K, h ≤ 0 on Q | sound | none |
| Unit, matrix remark | range of A at x and −x | ⟨p, Ax⟩ ≥ 0 and ≤ 0, so Aᵀp = 0 | true | none |
| 4.17(a) | the bounds | rebate ≤ M·2M^21 ≤ M^23; reset ≤ M·4M^21 ≤ M^24; cash ≤ M^22 + 2M^21 + M^5; Σ h ≤ M·M^2; excess ≥ −M^24 − M^3 − 1/M − M^2/G | ≥ −M^30 | none |
| 4.17(d)(ii), (iii) | weights (1/3, 2/3), (1/2, 1/2), T = 3; margin | (1, 2) total 3; (2, 2) total 4; loss ≤ M^2·M^30; (count/M)(1 − 1/G^2) ≥ M^(J−1)/2 ≥ M^32 | threat margin bulk/G^2 holds | none |
| 5.18(c) | a = −1, 0 | bounds −r ± ε; 0 at a = 0 | true | none |
| 5.20(b) | rebates | Σ_v wt·B·(2·diff − wr x − wr y + we x + we y) ≤ l·l·delta; delta ≥ 9(we x + we y) | true | none |
| 5.20(d), Summary headline | G = 11, 12, 5, 4 | coefficients (G^2 − 2G, G^2 − 2G + 10, G^2 − 2G − 10, G^2 − 12G): (99, 109, 89, −11), (120, 130, 110, 0); third is 5 at G = 5, −2 at G = 4 | holds for G ≥ 12 with no soundness | none |
| 5.20, Shannon comparison | φ = id, φ = 0; X = Y a fair bit | H(X − Y) ≥ H(φX) + H(Y) − H(φY) gives H(X) and H(Y); 0 < log 2 | true; independence needed | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | ports, reads, tests, determination, Can, ≤ |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can, ≤, pull-backs |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | clause (o): transitivity, sum rule, shifts, ex(d, f) ≤ T iff T determines f at depth d |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | a read determined at its depth is Can, probes included |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o), with 0 ≤ T |
| 4.16 | ConvexAnalysisAndDuality Layer 1 (the section this roadmap adds) | the unit of this package, id 1.5 | yes | statement (1) |

The compared-only pointers also resolve: PressureLawsAndTaggedPackets §§1.7 and 1.8, EntropyAndSourceCoding §1.1 and DiscreteTimeFinance §1.4 on main, SimultaneousFeasibilityOfPricesPartII 5.17(e), SimultaneousFeasibilityOfPricesPartIII 2.6 and 4.13, SimultaneousFeasibilityOfPricesPartIV 5.20, and the section PressureLawsAndTaggedPacketsPartV numbers 1.4 in EntropyAndSourceCoding.

**The supplier addition.** ConvexAnalysisAndDuality on main ends Layer 1 with `### 1.4 Linear alternatives`; 1.5 is the next free id and the unit takes the layer's form (a `###` heading, bold headlines carrying Lean names, a proof route, a needs line, Checks). It belongs there, is stated for an arbitrary convex subset of `ι → ℝ` and not for this roadmap's excess vectors, cites no source and derives both statements from the two Mathlib theorems on its needs line, and carries no record line. Mathlib has only the Hahn–Banach forms; Tau Ceti has Gordan's, Tucker's and Stiemke's alternatives for finite families, not the form for convex sets.

**Dependency check.**

    depcheck: 131 roadmaps, 623 edges, 0 problem(s)

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
    sections: 0 finding(s) against 56508f190a5f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Duplication and ownership.** By object over main and the open heads: no other text declares `card_cell_le_of_injective`, `colourProj` or the two unit names. The only other statement of this roadmap's objects is Layer 0 of SimultaneousFeasibilityOfPricesPartII, each of whose 19 sections opens "This section belongs in SimultaneousFeasibilityOfPrices, Layer k"; Scope and ownership here records it with this roadmap, the earlier in the merge order, as owner. That settlement was reached at the design stage and nothing in this package can change the other text; it is listed for the human reviewers.

Overlap check: read SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, PressureLawsAndTaggedPacketsPartIV (the list on main is empty); shared with SimultaneousFeasibilityOfPricesPartII: the objects of 1.1–1.7, 1.21, 2.8–2.10, 3.11, 3.12, 4.14, 4.15, 4.17 and 5.18–5.20, owner this roadmap; ConvexAnalysisAndDuality §1.5, owner ConvexAnalysisAndDuality (C01); Parts III and IV cite this roadmap and share no object.

Downstream use: the contract of (P, E), 1.7(h), in which the inventory theorem of SimultaneousFeasibilityOfPricesPartII is stated, 6 clauses: palette → 1.6(c); extra → 1.7(a); finite set of at most M tickets → 1.7(h) with 1.7(a), (e), (g); table on the token catalog → 1.1(d), 1.2(c); Blanket, Cap → 1.7(b), (f); Holds → 1.7(c), (d), (e), (g) with tests from PressureLawsAndTaggedPackets §1.6.
Downstream use: wallet bank for (P, E), 3.12(e), the theorem's hypothesis, 5 clauses: good predicate and start → 3.12(e), wallets 3.11(b); Sound → 3.12(d); peel → 3.11(b), (c); produce → 3.12(a), (b); execute → 3.12(c).
Downstream use: the threat of an unsolved book, 4.17(d)(iii), 5 clauses: book → 4.14(a); Solved, Quoted → 4.14(b); play → 4.17(c); debts, earnings, bulk → 4.17(a), (c); separation → ConvexAnalysisAndDuality §1.5 (the unit).
In Lean none of the three is statable at the pins, for the reason the module docstring gives; I wrote no trial statement for them, the carrier of tests being absent.

**Copyright.** Wording and arrangement as in the line `Source independence:` above. No table, figure or list is taken over from a source.

Filed text: 20 sections compared, with the scope paragraphs and "Why it matters" (board issue 41540); departures: none. Carried by following a text to its present id: PressureLawsAndTaggedPackets §2(a) as §1.6, PressureLawsAndTaggedPacketsPartIV §1 as §1.1(o), the addition "to ConvexAnalysisAndDuality §1.4" as its new §1.5; the filed citation of ActivationOfProjectedProducts Part I §3(d) for stitching is stated here as 1.21, that roadmap being absent from the merge order. Beyond the filed text and true: 1.1(f), the Lean declarations, the added Checks.

## Not verifiable

- The design of ActivationOfProjectedProducts that the author's report describes (its statement of stitching) lives in a board pull request whose files I was not given; the stitching paragraph of Scope and ownership was checked only against this roadmap's own 1.21.
- OAI26lib was read as text; nothing of it was built, so "proved in the collection's Lean development" rests on the declarations having proof terms in the files, which they do in every file I opened.
- The journal of Tao10 was not checked at the publisher; the text read is arXiv v5.

Automatic checks set aside as false positives: the lead that ConvexAnalysisAndDuality §1.5 is defined only by an open revision that must merge first (the section cited is this package's own unit).

## Source issues

- **Misprint** in Tao10 at the sentence before (12), printed page 4: the source spells the distance "Rusza"; it should be "Ruzsa", as elsewhere in the paper; affects nothing.

## For the human reviewers

- Scope rests on maintainers' decision 1: both headline sources (OAI26TSF, OAI26lib) are machine-written and unrefereed, as the README's Conventions and `sources.toml` say.
- Reuse: `Shape` and `Shape.card_cell_le_of_injective` in `Suggested.lean` follow `Shape` and `Shape.card_le` of openai/math, lean/OAI/NumberTheory/EllipticRank/Gems/Shape.lean (Apache-2.0): same field names `cell`, `Sig`, `coord`, `coord_smul`, same conclusion.
- Ownership across two texts: Layer 0 of SimultaneousFeasibilityOfPricesPartII (open pull request 8496) still lists 19 sections of this roadmap under "This roadmap owns"; both texts name this roadmap as their home. When that Layer 0 becomes citations is a maintainer's decision.
- ConvexAnalysisAndDuality §1.5 is added by this package and by pull request 8496; which copy stays is decided at the second merge (C01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8148fb615925215359d14bb8752ee55a4a22a31", "job": "REV-PKG-SimultaneousFeasibilityOfPrices", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
