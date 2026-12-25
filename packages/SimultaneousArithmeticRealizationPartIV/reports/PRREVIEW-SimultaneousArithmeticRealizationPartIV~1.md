# Review of SimultaneousArithmeticRealizationPartIV (pull request #8832 at b5c0a8c)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding: twelve of the thirteen sections rest on four roadmaps (SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices) that are not on main, in no open pull request and not in the merge order, so 77 Needs citations point at text the repository does not have, and the clean dependency and section checks come only from writing those citations without the section sign; the finding re-raises one that an earlier repair settled as not actionable. The mathematics checks out: the headline statements 3.8(e), 3.10(d) and 4.13(a) match the formal library, all 233 library names exist where cited, and the scale arithmetic and every Check recompute. There are three small corrections (two on the description, one on how 3.8(f) relates to 3.8(d)) and no format notes; placing the missing suppliers in the merge order, and where the SimultaneousFeasibilityOfPrices sections are cited, are left to the human reviewers.

## R01 (P1) — Twelve of the thirteen sections rest on four roadmaps that are not on main, in no open pull request and not in the merge order, so 77 Needs citations point at text the repository does not have

Theaters, shards, the tower of scales, rolls and coupons, traces, feet, bids, seats and rosters, the objects in which receipts, the tensorization 3.8(e) and the ledger 3.10(d) are stated, would be cited from roadmaps no reader can open, and the merge order would not place this roadmap after its own suppliers.

SimultaneousArithmeticRealization (30 citations on the Needs lines, for instance its §§2.7–2.9 on the Needs line of 2.3, line 162), ActivationOfProjectedProducts (20), ActivationOfProjectedProductsPartII (5) and SimultaneousFeasibilityOfPrices (22) are not on main, not among the 500 open roadmap pull requests and not in the merge order; on the board each is a design whose last review asked for changes. Every section except 2.5 cites at least one of them. The checks are silent because the Conventions (line 34) have these citations written "as the roadmap's name followed by one id, without a section sign", a form the checks do not read while the cited roadmap is absent: on the README as submitted the section check reports 0 findings, and on a copy with the signs restored it prints 123 lines `UNRESOLVED: … no roadmap has that name`. Three further suppliers written the same way (SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPricesPartIV) stand before this roadmap in the merge order and their accepted designs carry every cited id, so they are admissible, but none of them has a pull request yet either.

No edit inside this folder makes the citations resolve. The smallest repair is to keep the pull request a draft until the four stand in the merge order before it and the three design-stage suppliers have pull requests, then to write all seven with the section sign (`SimultaneousArithmeticRealization §2.9`), drop the Conventions sentence on the sign-less form and name the seven in the description. For SimultaneousFeasibilityOfPrices a home already exists: its §§1.1, 1.4, 1.5 and 1.6 are stated, each marked as belonging to SimultaneousFeasibilityOfPrices Layer 1, as §§0.1, 0.4, 0.5 and 0.6 of SimultaneousFeasibilityOfPricesPartII, which is open and earlier in the merge order; whether the citations may follow that text there is the maintainers' decision.

Re-raised: finding F01 of the first adversarial round, raised by both of its passes, on these same suppliers that stand neither on main nor in the merge order; the repair after that round settled it as not actionable in the package.

The repair called this not actionable in the package because only the maintainers can place the suppliers and signing the citations makes the section check refuse them. At the pull request the folder itself is what merges; the refusal is the true state of the citations, not a reason to write them in a form the check cannot read; and part of the reason is out of date, since SimultaneousArithmeticRealizationPartIII has entered the merge order and the SimultaneousFeasibilityOfPrices sections now have a provisional home in an open pull request.

## C01 — The description says that every roadmap named in the README that is not on main is a consumer, but seven roadmaps on the Needs lines are suppliers missing from its merge-order paragraph

The sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" tells a reader that the merge-order paragraph lists every prerequisite, yet it omits SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII and SimultaneousFeasibilityOfPricesPartIV. A text that would be right: "Seven suppliers on the Needs lines have no pull request yet: SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII and SimultaneousFeasibilityOfPricesPartIV are accepted designs earlier in the merge order; SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousFeasibilityOfPrices are designs in no merge order. This pull request waits for them."

## C02 — The description's summary block gives the award as a supremum of scores, and its body says the Lean file states definitions and theorems; the award is a supremum of merits, and the file declares nothing

The block says each receipt "has as award the supremum over lifts of its scores −ht + L·e − 2L·toll", while 2.3 (line 144) takes the supremum of the merits, score − dust^8·ramp, which can differ from the score by up to dust^5 (2.3(d)); "the supremum over lifts of its merits, the score −ht + L·e − 2L·toll less dust^8 times a ramp" would be right. The sentence "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" describes a file that declares nothing (as README line 46 says); "`Suggested.lean` declares nothing; its docstring names the three headlines and the carriers they lack" would be right.

## C03 — 3.8(f) is called the case that (d) uses, and the Summary says the bound follows from it, but the route of (d) says (f) does not apply directly

The last sentence of (f) (line 319, "In the case that (d) uses, Λ is finite…"), the Summary (line 8, the bound "follows along a balanced tree by a lemma on real functions") and the Conventions (line 46, the lemma "behind 3.8(d)") present (d) as an application of (f), but the route of (d) (line 326) says that applying (f) to F(S) = award(pi(q|S)) would need the award of a product to be unchanged when its index set is replaced by an equivalent one, and runs the induction on the families instead; an implementer led by the Summary meets that missing step. Either state that reindexing invariance of the award as a clause of 2.7(a) and apply (f) in (d), or reword the end of (f) to "(d) runs the same induction on families of receipts" and the Summary to "by the induction that dyadic splitting states for real functions on finite sets".

## Verified sound

Adversarial pass (sampled targets: all thirteen sections; the headlines; the targets the remarks touch).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| (S1)–(S3) scale | least tower L = l^32, G = L^32, M_I = G^64, J = l | G ≥ J^1024; M_I ≥ J^65536 ≤ 2^J fails at J = 2^20 (1 310 720 > 1 048 576), holds at 2^21 | hold; scales exist only for J ≳ 1.34·10^6, lower bounds stay true | none |
| (D1)–(D3) dial | N = G^10000, M ≥ 10^6 | 10N ≤ N² ≤ n; G³ ≤ N; 4N² ≤ 4M² ≤ M³ ≤ 1/ε so εN ≤ 1/(4N) | hold | none |
| 1.1(b) | s = {ρ₁, ρ₂}, e = log 2, log 3; d = −1 | p_start(s)(tap(x, −1)) = −log 6 = −1.791759 = −H₀(s, x) | consistent with (c), (e) | none |
| 1.1(d) | f = id; f = 0 | both sides H₀(s∪t, x+y); left 0, right H₀(s∪t, x+y) − H₀(s, x) ≥ 0 | holds; library `dpi` has the same hypotheses | none |
| 1.1(e) | x = y = 0; Shannon (X, Y, Z) = (−x, z, y) | right Σ_s e(ρ) ≥ 0 = left; H(z) + H(x+y) ≤ H(z+x) + H(z−y) | matches `Over.triangle`, EntropyAndSourceCoding §1.4 at #8425 | none |
| 1.2(a) | i = 0, 2N − 1; wrong rise(i) = 5i | rise = 10N, 5; the wrong ramp reads row 0 at depth 0 | ramp ≤ 10N·e, equality at null pile | none |
| 1.2(b), (c) | one-point shard; G = 2 | E(r) = 2nNW, E(dbl r) = 4nNW, e halves; 2G² = 8 = G³ | hold | none |
| 2.3(c), (d) | merits unbounded; vol src ≤ H², 10N ≤ H | sSup = 0 (`Real.sSup_of_not_bddAbove`), `play_all` has `omit C`; dust^8·10N·H² ≤ dust^8·H³ = dust^5 | (c) needs no Rolling; (d) holds under it | none |
| 2.4(d) | f = g = 0 on D ≠ 0 | deck left, right ≤ 0 so entropies 0; identity forces ent(deck x) = 0 | injectivity needed (Check true); `cut` takes traffic, injectivity | none |
| 2.5(b) | g = 0, κ = x; f = g = id, κ = 0 | left = right − δ(x); ent(x) ≤ ent(x) + δ(x) | hold, slack δ ≥ 0 | none |
| 2.6(d), (e) | H = 10^6, v = 0; identity part | 3/H³ + 1/H^62 + 2/H = 2.000000000003·10^(−6) ≤ 1; G·H·(dust^5 + dust^64) ≤ 2·10^(−18) | hold; `Compatible.split`, `leaf` agree | none |
| 2.7(d) | roll {0,1}; roll {0,1,2} with bit at 0 only | toll = e/2, score = −ht; toll = e/3, score = −ht + Le/3 > 0 | fair bit needed; part of a roll (SFP-II §0.6(a)) | none |
| 3.8(c) | Λ = ∅ | fee(0)/G = dust/G > 0 against empty sum 0 | "nonempty" needed (`lot_fee [Nonempty J]`) | none |
| 3.8(e) headline | Λ = ∅; J ≥ 10^6 | score ≤ L·0 − ht ≤ 0; (J^5+1)/G ≤ 2/J^1019 ≤ 1/2, so (J^5+1)·fee/G + dust^5 ≤ fee | holds; `Receipt.Series.tensor` same hypotheses | none |
| 3.8(f) | Λ = {1,2}, a = 0, c = 1, F = (0, 1, 1, 4) | splits 4 ≤ 4, 6, 6; bound at d = 1 is 4, attained; factor 1 gives 2 | true and sharp; (d) does not apply it | C03 |
| 3.8(f) vs Mathlib | F(S) = f(Σ_S g), c = 0 | reduces to f(0) ≤ 0 and subadditivity; pinned lemma's hypothesis is f 0 ≤ 0 | agreement | none |
| 3.9(c), (e) | N = 10^6, ε = 10^(−6) | starter loss ≤ 3/(4N) = 7.5·10^(−7); ε^9 < 2ε^16 means 1 < 2·10^(−42) | hold | none |
| 3.10(d) headline | Λ = ∅; Λ a point | score ≤ 0 = S(empty product) + 0; score ≤ award + dust^5 ≤ S(d) + fee | holds; `Supplier.ledger` same hypotheses | none |
| 3.10(e) | L ≤ G^(1/32), M_I ≥ G^64 | 2L·M_I² ≤ M_I³/2; ht ≤ L·M_I + M_I³ + dust^64 ≤ M_I⁴ | holds | none |
| 4.12(b) | one seat, rate log 3, D/Z = 1 | H₀ = log 3 = 1.098612 = ent(deck) | consistent | none |
| 4.13(a) headline | null pile; fountain(a) | e = 0 ≤ vol a; e = vol a, cap attained; `Pile.cap` takes no Rolling | holds | none |
| 4.13(g) headline | Rolling ⇒ traffic; traffic ⇒ Rolling | `Theater.Rolling` is (traffic, cap); cap holds for every theater by 4.13(a) | iff in both directions | none |
| 4.13(f) | slots at one row label | 2·#(stock slots)·#D on both sides | true | none |
| 3.8(e), 3.10(d) clauses | theater, shard, roll, scale, coupons | providers SimultaneousArithmeticRealization §§2.8–2.9, SimultaneousFeasibilityOfPrices §§1.1, 1.5, 1.6: no text in repository | unprovided | R01 |
| pull request text | prerequisites sentence; award; Lean file | seven suppliers absent from text; award is sSup of merits; file declares nothing | three sentences wrong | C01, C02 |

Downstream use: 3.8(e), 10 clauses: theater t → SimultaneousArithmeticRealization §2.9 (no text in the repository, R01); shard r → SimultaneousArithmeticRealization §2.8 (R01); roll R → SimultaneousFeasibilityOfPrices §1.6(a) (R01; text at SimultaneousFeasibilityOfPricesPartII §0.6); Rolling(t) → SimultaneousArithmeticRealizationPartII §2.5(d) (accepted design); series P → 3.8 with 2.3, 2.6, 2.7(a); receipts → 2.3 over PressureLawsAndTaggedPacketsPartIV §2.2 and PressureLawsAndTaggedPacketsPartV §1.1; #Λ ≤ H → SimultaneousFeasibilityOfPrices §1.5 (R01; SimultaneousFeasibilityOfPricesPartII §0.5); entry x → SimultaneousArithmeticRealizationPartII §2.5 (design); award → 2.3; fee → SimultaneousFeasibilityOfPrices §1.5 (R01). Not statable at the pins (no theater, receipt, shard or deck in Mathlib or Tau Ceti); the module docstring is right.

Downstream use: 3.10(d), 8 clauses: WAPI → PressureLawsAndTaggedPackets §2.1 (open head); Rolling → SimultaneousArithmeticRealizationPartII §2.5(d); Social → 3.10; supplier over a catalog → 2.7(c) with SimultaneousFeasibilityOfPrices §1.1(e) (R01); coupons, values S and products → SimultaneousFeasibilityOfPrices §1.6(b) (R01); honors → 3.10; invoice → 2.7(c); fee → SimultaneousFeasibilityOfPrices §1.5 (R01). Not statable at the pins, as the docstring says.

- Source locators: 233 declaration names on the 13 Locators lines found in the 28 Gate files named at commit 25d68c0 (LEX and DeskTheory names in their 3 files); statements of `Series`, `Series.tensor`, `depth`, `single`, `void`, `lot_fee`, `len_depth`, `score`, `merit`, `award`, `play_all`, `Rolling`, `Social`, `serves`, `honors`, `ledger`, `Pile.cap`, `Part`, `Halving`, `split`, `leaf`, `retap`, `residue`, `imprint`, `Cut`, `cut`, `Entry`, `loss`, `Top`, `Over`, `dpi`, `triangle`, `Share` read beside the README, all agreeing; no `sorry`, `admit` or `axiom` in the 28 files; OAI26TSF §9.1 and Definitions 9.1–9.3 (p. 227), Definition 9.4, Example 9.5, Theorem 9.6 (p. 228), the two passages (p. 230), Lemma 9.7 (p. 231), the proof (from p. 233), Theorem 9.27 (p. 260), running heads of 227 and 228 checked, and the six comparison lines agree with the text.
- Library at the pin: `Finset.le_sum_of_subadditive`, generated from `le_prod_of_submultiplicative` in `Mathlib/Algebra/Order/BigOperators/Group/Finset.lean` with hypothesis `f 1 ≤ 1`, so f 0 ≤ 0 as the README says; `Mathlib/Basic/Real/Basic.lean` exists; no theater, receipt, shard or deck in the pinned Tau Ceti.
- Cross-roadmap citations: 161 on the Needs lines (table below): 38 at open heads (PressureLawsAndTaggedPackets 4300cfd, PressureLawsAndTaggedPacketsPartIV 9924448, PressureLawsAndTaggedPacketsPartV aa68aba, SimultaneousFeasibilityOfPricesPartIII cd8f9a2), all holding; 46 to three accepted board designs, ids present and clauses spot-checked; 77 to the four absent roadmaps (R01); prose citations found and stating what is said: PressureLawsAndTaggedPacketsPartIII §§3.7, 4.9(d), PressureLawsAndTaggedPacketsPartXI §§2.6, 3.10 and Layer 2, SimultaneousFeasibilityOfPricesPartIII §5.14 and its naming of 1.1(e), PressureLawsAndTaggedPackets §§2.3, 2.12, ChannelCoding §1.4 on main, and the 1–24 layering of SimultaneousArithmeticRealizationPartV's filed text.
- Automatic checks: all passed at this head; my runs: dependency check `127 roadmaps, 596 edges, 0 problem(s)`, section check `0 finding(s)`; the same README with the seven suppliers signed gives 123 `UNRESOLVED` lines; nothing changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` prints no message; the file has no declaration, so no `sorry` warning and no `#check` binder comparison to make; no `set_option`.
- Filed text: 21 sections compared (the five paragraphs of the opening, §§1–14, "Why it matters", "Known sources"); departures: none. Statuses carried ("T1 given X" names the weaker clauses a route uses and conditions no statement); family ids follow the texts to their present ids; beyond the filed text, 3.8(f), 4.13(g) and the routes of 1.1(d), (e) through SimultaneousFeasibilityOfPricesPartIV §2.4(c) and SimultaneousFeasibilityOfPricesPartIII §4.13(c), all reviewed and true.
- Overlap check: read SimultaneousFeasibilityOfPricesPartIII, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartII, PressureLawsAndTaggedPacketsPartXII (none on main or by results listed); shared: the trace triangle (owner SimultaneousFeasibilityOfPricesPartIII §4.13(c), cited), kits and Grading (owner PressureLawsAndTaggedPacketsPartIV §§2.2–2.3, cited), the SimultaneousFeasibilityOfPrices sections that SimultaneousFeasibilityOfPricesPartII states provisionally in its Layer 0 (R01); "receipt" and "ledger" of PressureLawsAndTaggedPacketsPartXII §0.6 are another object; nothing else shared.

Source independence: 26 passages compared with 2 sources (the 13 statements against OAI26lib declarations and docstrings; the six comparison lines, the 2.7 pad and the Summary against OAI26TSF Definitions 9.1–9.4, Example 9.5, Theorem 9.6 and the image-and-kernel passage), none shared beyond formulas, standard names and quoted titles; largest share OAI26lib, 33 file locators carrying 233 declaration names, against 21 numbered OAI26TSF locators; contents compared with OAI26lib (Gate folders Lesson, Ord, Cash, Tag, Bridge, each layer drawing on two or more) and OAI26TSF Section 9.1: independent, the order forced by the Needs lines 2.6 ← 2.3–2.5, 3.8 ← 2.3, 2.6, 2.7, 3.10 ← 3.8, 3.9, 4.13 ← 4.12, 1.1, 1.2.

Research link: 3.8(e) and 3.10(d) feed the realization theorem, OAI26TSF Theorem 9.27 (OpenAI, 2026, p. 260), a step of that manuscript's proof that Tate–Shafarevich groups of abelian varieties over number fields are finite; rests on the README's Summary and on OAI26TSF Section 9.1, both unrefereed.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines 3.8(e), 3.10(d) and 4.13(a) are `Receipt.Series.tensor`, `Supplier.ledger` and `Pile.cap` of openai/math at 25d68c0, and 4.13(g) unfolds `Theater.Rolling` with `Pile.cap`. Field: mathematics. The pull request's author (CBirkbeck) matches no source author (OpenAI).

Supplier citations of the changed sections (every section is new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProducts 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.1 | ActivationOfProjectedProducts 3.7 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.1 | ActivationOfProjectedProducts 3.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.1 | ActivationOfProjectedProducts 4.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.1 | ActivationOfProjectedProducts 4.11 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.1 | SimultaneousArithmeticRealizationPartII 3.6 | accepted board design only | yes | H₀, Hw, roster comparison; no pull request |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | reads, tests, order ≤ |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §4.13 | open head cd8f9a2 | yes | (c) triangle for trace prices, A@0 = A |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV 2.4 | accepted board design only | yes | (c) data processing along a homomorphism; no pull request |
| 1.2 | SimultaneousArithmeticRealization 2.7 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.2 | SimultaneousArithmeticRealization 2.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.2 | SimultaneousArithmeticRealization 2.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.2 | SimultaneousArithmeticRealization 3.13 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design only | yes | preorder, packets, FullAt 0; no pull request |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.2 | accepted board design only | yes | products and blocks of decks; no pull request |
| 1.2 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design only | yes | lifts, glue, copies; no pull request |
| 1.2 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design only | yes | piles; (d) rolling; no pull request |
| 1.2 | SimultaneousArithmeticRealizationPartII 3.9 | accepted board design only | yes | (d) vol S(r) ≤ G²; no pull request |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | reads, tests, order ≤ |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | decks, mk, map, prod, push |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | rank, ent, data processing, triangular law, δ |
| 1.2 | SimultaneousFeasibilityOfPrices 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 1.2 | SimultaneousFeasibilityOfPrices 1.5 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.3 | SimultaneousArithmeticRealization 2.7 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.3 | SimultaneousArithmeticRealization 2.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.3 | SimultaneousArithmeticRealization 2.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.3 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design only | yes | preorder, packets, FullAt 0; no pull request |
| 2.3 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design only | yes | lifts, glue, copies; no pull request |
| 2.3 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design only | yes | piles; (d) rolling; no pull request |
| 2.3 | SimultaneousFeasibilityOfPrices 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.3 | SimultaneousFeasibilityOfPrices 1.5 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.3 | SimultaneousFeasibilityOfPrices 1.6 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.3 | PressureLawsAndTaggedPackets §1.7 | open head 4300cfd | yes | flows, contexts, ent_c |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | kits, stations, residual, flight, cap, traffic, desk API |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | decks, mk, map, prod, push |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | rank, ent, data processing, triangular law, δ |
| 2.4 | PressureLawsAndTaggedPackets §1.7 | open head 4300cfd | yes | flows, contexts, ent_c |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | kits, stations, residual, flight, cap, traffic, desk API |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | open head 9924448 | yes | (a) every kit with traffic has Grading |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | decks, mk, map, prod, push |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | rank, ent, data processing, triangular law, δ |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.4 | SimultaneousArithmeticRealization 2.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.4 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design only | yes | preorder, packets, FullAt 0; no pull request |
| 2.4 | SimultaneousArithmeticRealizationPartII 1.2 | accepted board design only | yes | products and blocks of decks; no pull request |
| 2.4 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design only | yes | joint packets, carry law, cold-price comparisons; no pull request |
| 2.5 | PressureLawsAndTaggedPackets §1.7 | open head 4300cfd | yes | flows, contexts, ent_c |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | open head 4300cfd | yes | the flow laws |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | decks, mk, map, prod, push |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | rank, ent, data processing, triangular law, δ |
| 2.5 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design only | yes | preorder, packets, FullAt 0; no pull request |
| 2.6 | SimultaneousArithmeticRealization 2.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.6 | SimultaneousArithmeticRealization 2.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.6 | SimultaneousArithmeticRealization 3.13 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.6 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design only | yes | preorder, packets, FullAt 0; no pull request |
| 2.6 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design only | yes | lifts, glue, copies; no pull request |
| 2.6 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design only | yes | joint packets, carry law, cold-price comparisons; no pull request |
| 2.6 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design only | yes | piles; (d) rolling; no pull request |
| 2.6 | SimultaneousFeasibilityOfPrices 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.6 | SimultaneousFeasibilityOfPrices 1.5 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | kits, stations, residual, flight, cap, traffic, desk API |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | decks, mk, map, prod, push |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | rank, ent, data processing, triangular law, δ |
| 2.6 | ActivationOfProjectedProductsPartII 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.6 | ActivationOfProjectedProductsPartII 1.2 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.7 | SimultaneousArithmeticRealization 2.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.7 | SimultaneousArithmeticRealizationPartII 1.2 | accepted board design only | yes | products and blocks of decks; no pull request |
| 2.7 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design only | yes | lifts, glue, copies; no pull request |
| 2.7 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design only | yes | joint packets, carry law, cold-price comparisons; no pull request |
| 2.7 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design only | yes | piles; (d) rolling; no pull request |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.7 | SimultaneousFeasibilityOfPrices 1.4 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.7 | SimultaneousFeasibilityOfPrices 1.6 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | decks, mk, map, prod, push |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | rank, ent, data processing, triangular law, δ |
| 3.8 | SimultaneousArithmeticRealization 2.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.8 | SimultaneousArithmeticRealization 2.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.8 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design only | yes | lifts, glue, copies; no pull request |
| 3.8 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design only | yes | piles; (d) rolling; no pull request |
| 3.8 | SimultaneousFeasibilityOfPrices 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.8 | SimultaneousFeasibilityOfPrices 1.5 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.8 | SimultaneousFeasibilityOfPrices 1.6 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.9 | SimultaneousArithmeticRealization 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.9 | SimultaneousArithmeticRealization 2.7 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.9 | SimultaneousArithmeticRealization 2.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.9 | SimultaneousArithmeticRealization 2.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.9 | SimultaneousArithmeticRealization 3.12 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.9 | SimultaneousArithmeticRealization 3.13 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design only | yes | lifts, glue, copies; no pull request |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design only | yes | joint packets, carry law, cold-price comparisons; no pull request |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design only | yes | piles; (d) rolling; no pull request |
| 3.9 | SimultaneousArithmeticRealizationPartIII 2.7 | accepted board design only | yes | (c) costumes, carried under WAPI; no pull request |
| 3.9 | SimultaneousArithmeticRealizationPartIII 3.13 | accepted board design only | yes | (a) starters, initial supply; (b) room, trim; no pull request |
| 3.9 | SimultaneousFeasibilityOfPrices 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.9 | SimultaneousFeasibilityOfPrices 1.5 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.9 | PressureLawsAndTaggedPackets §2.1 | open head 4300cfd | yes | the world rules WAPI |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | kits, stations, residual, flight, cap, traffic, desk API |
| 3.10 | SimultaneousArithmeticRealization 2.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.10 | SimultaneousArithmeticRealization 2.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.10 | SimultaneousArithmeticRealization 3.12 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.10 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design only | yes | lifts, glue, copies; no pull request |
| 3.10 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design only | yes | piles; (d) rolling; no pull request |
| 3.10 | SimultaneousArithmeticRealizationPartIII 3.13 | accepted board design only | yes | (a) starters, initial supply; (b) room, trim; no pull request |
| 3.10 | SimultaneousFeasibilityOfPrices 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.10 | SimultaneousFeasibilityOfPrices 1.5 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.10 | SimultaneousFeasibilityOfPrices 1.6 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | open head 4300cfd | yes | the world rules WAPI |
| 3.10 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | decks, mk, map, prod, push |
| 3.10 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | rank, ent, data processing, triangular law, δ |
| 3.11 | SimultaneousArithmeticRealization 2.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.11 | SimultaneousArithmeticRealization 3.12 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.3 | accepted board design only | yes | lifts, glue, copies; no pull request |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design only | yes | piles; (d) rolling; no pull request |
| 3.11 | SimultaneousArithmeticRealizationPartIII 3.13 | accepted board design only | yes | (a) starters, initial supply; (b) room, trim; no pull request |
| 3.11 | SimultaneousFeasibilityOfPrices 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.11 | SimultaneousFeasibilityOfPrices 1.5 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.11 | SimultaneousFeasibilityOfPrices 1.6 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 3.11 | PressureLawsAndTaggedPackets §2.1 | open head 4300cfd | yes | the world rules WAPI |
| 4.12 | ActivationOfProjectedProducts 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.12 | ActivationOfProjectedProducts 3.6 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.12 | ActivationOfProjectedProducts 3.7 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.12 | ActivationOfProjectedProducts 3.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.12 | ActivationOfProjectedProducts 4.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.12 | ActivationOfProjectedProducts 4.11 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.12 | ActivationOfProjectedProducts 5.12 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.12 | ActivationOfProjectedProducts 5.13 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.12 | SimultaneousArithmeticRealizationPartII 1.1 | accepted board design only | yes | preorder, packets, FullAt 0; no pull request |
| 4.12 | SimultaneousArithmeticRealizationPartII 3.6 | accepted board design only | yes | H₀, Hw, roster comparison; no pull request |
| 4.12 | SimultaneousArithmeticRealizationPartIII 1.4 | accepted board design only | yes | realizations of a live signal; no pull request |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | reads, tests, order ≤ |
| 4.12 | PressureLawsAndTaggedPackets §1.7 | open head 4300cfd | yes | flows, contexts, ent_c |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | kits, stations, residual, flight, cap, traffic, desk API |
| 4.12 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | decks, mk, map, prod, push |
| 4.12 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | rank, ent, data processing, triangular law, δ |
| 4.13 | SimultaneousArithmeticRealization 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | SimultaneousArithmeticRealization 2.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | SimultaneousArithmeticRealization 2.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | SimultaneousArithmeticRealization 3.12 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | SimultaneousArithmeticRealization 3.13 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.4 | accepted board design only | yes | joint packets, carry law, cold-price comparisons; no pull request |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.5 | accepted board design only | yes | piles; (d) rolling; no pull request |
| 4.13 | SimultaneousArithmeticRealizationPartII 3.6 | accepted board design only | yes | H₀, Hw, roster comparison; no pull request |
| 4.13 | SimultaneousArithmeticRealizationPartII 4.10 | accepted board design only | yes | tuned signals; no pull request |
| 4.13 | SimultaneousArithmeticRealizationPartII 4.12 | accepted board design only | yes | springs; no pull request |
| 4.13 | SimultaneousArithmeticRealizationPartII 6.18 | accepted board design only | yes | (a) H(x) ≤ vol a for tracks; no pull request |
| 4.13 | SimultaneousArithmeticRealizationPartIII 1.4 | accepted board design only | yes | realizations of a live signal; no pull request |
| 4.13 | SimultaneousArithmeticRealizationPartIII 2.12 | accepted board design only | yes | types along cold descent; no pull request |
| 4.13 | ActivationOfProjectedProducts 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | ActivationOfProjectedProducts 3.6 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | ActivationOfProjectedProducts 3.7 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | ActivationOfProjectedProducts 3.8 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | ActivationOfProjectedProducts 4.9 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | ActivationOfProjectedProducts 5.12 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | ActivationOfProjectedProducts 5.13 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | ActivationOfProjectedProductsPartII 1.2 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | ActivationOfProjectedProductsPartII 2.6 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | SimultaneousFeasibilityOfPrices 1.1 | no: not on main, in no open pull request or merge order | not readable | R01 |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | reads, tests, order ≤ |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head 9924448 | yes | kits, stations, residual, flight, cap, traffic, desk API |
| 4.13 | PressureLawsAndTaggedPacketsPartV §1.1 | open head aa68aba | yes | decks, mk, map, prod, push |
| 4.13 | PressureLawsAndTaggedPacketsPartV §1.2 | open head aa68aba | yes | rank, ent, data processing, triangular law, δ |

## Not verifiable

- ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices and SimultaneousArithmeticRealization: no roadmap text on main, at an open head or in the board checkout available to me (filed targets and design reviews only), so the 77 clauses cited from them were not read (R01).
- SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII and SimultaneousFeasibilityOfPricesPartIV were read as accepted board designs; every cited id exists and the clauses used were spot-checked, but the texts can change before their pull requests.
- The Check "The empty root set" of 1.1 and the Downstream-consumers sentence about SimultaneousArithmeticRealization rest on the texts of ActivationOfProjectedProducts and SimultaneousArithmeticRealization, which I could not read.
- The routes marked T2 rest on the collection's Lean proofs, which I read as text and did not build.

## Source issues

- none

## For the human reviewers

- Order (R01): ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices and SimultaneousArithmeticRealization are board designs whose last reviews asked for changes; none is in the merge order, where this roadmap stands at line 604.
- Ownership: SimultaneousFeasibilityOfPricesPartII (open, merge order line 601) states the four SimultaneousFeasibilityOfPrices sections cited here as its §§0.1, 0.4, 0.5, 0.6, each headed as belonging in SimultaneousFeasibilityOfPrices Layer 1; whether citations may follow that text there is the maintainers' call.
- The same sign-less form for ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices stands on the Needs lines of SimultaneousFeasibilityOfPricesPartIII at its open head (its README line 78 on), a form the section check does not read while those roadmaps are absent.
- Licence: both sources are in openai/math under Apache-2.0 (manifest); the filed text (section "Licence class of the sources", board issue 41550) notes an unfilled copyright placeholder and no copyright line in the Lean files.
