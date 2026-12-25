# Review of SimultaneousFeasibilityOfPricesPartIV (pull request #8871 at 9e15a1b)
**Verdict:** needs changes

**Summary.** Possibly out of scope: headline 2.4(c), data processing for an arbitrary homomorphism, is stated by no source; the OpenAI collection has only the projection case. Changes are needed for one finding (P1): the two suppliers that define the objects of every headline, SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts, have no text in the roadmap repository, and the README keeps them off its Needs lines, so 143 citations resolve nowhere and the checks that schedule work from the Needs lines never see them. This re-raises the design round's F01, whose reason does not carry over to a merge into main. The mathematics I checked holds: the fifteen sampled sections agree with the collection's declarations, the manuscript locators hold at their printed pages, and every Check and constant I recomputed is right. There are two small corrections and no format notes; the order of the family, an overlap between two other roadmaps and the scope of 2.4(c) are left to the human reviewers.

## R01 (P1) — Every section rests on SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts, which have no text in the roadmap repository, and the Needs lines are written so that no tool sees them

Once this merges, main carries 61 citations of SimultaneousFeasibilityOfPrices (§§1.1, 1.4–1.6, 3.11, 3.12, 5.18) and 82 of ActivationOfProjectedProducts (§§1.1, 2.3, 3.6–3.8, 4.9–4.11, 5.12, 5.13) that resolve nowhere. Every headline is stated in objects defined only there: environments, traces, prices, bids and the entropy at a foot (ActivationOfProjectedProducts); palettes, wallets, Production, Execution and the wallet bank itself (SimultaneousFeasibilityOfPrices §3.12(e), which 5.20 is stated against). So 5.20, 1.2(a), 3.12(f), 4.19(d) and 2.4(c) cannot be read or scheduled from the repository, and nobody owns what an implementer would build them on.

How I know: neither name is a folder on main, and no open roadmap pull request adds either one (I searched the full list). SimultaneousFeasibilityOfPrices stands in the merge order before this roadmap but exists only as an accepted design on the board. ActivationOfProjectedProducts is not in the merge order, and the last review of its design asked for changes. The README itself keeps them out of view. The Conventions bullet "Needs lines and Dependencies" (line 33) says the sections of these two roadmaps are "cited at the claims that use them and listed … in the Dependencies of its layer", not on the Needs lines, although the filed text puts them on its Needs lines (board issue 41543, for example the Needs line of its §1). That is why the dependency check (0 problems) and the section check (0 findings) pass. On a copy, I added "SimultaneousFeasibilityOfPrices §§1.6 and 3.12; ActivationOfProjectedProducts §1.1" to the Needs line of 5.20 (line 560); the section check then reports all three citations as unresolved, because no roadmap has those names. The merge-order paragraph of the description names neither roadmap. The only text in the repository that states wallets and the wallet bank is SimultaneousFeasibilityOfPricesPartII §§0.11–0.12, an open pull request that comes later in the merge order than this roadmap, so this roadmap cannot cite it.

Re-raised: F01. The design repair answered that the suppliers had board designs carrying every cited id, and that admitting them to the merge order was the intake's decision, not an edit of the package. That answer fit a design, but it fails for a pull request to main, for three reasons:
- ActivationOfProjectedProducts is still outside the merge order, with a design sent back for changes, so it is not one of the suppliers this roadmap may consume.
- SimultaneousFeasibilityOfPrices has been admitted to the order, but there is still no roadmap text that could merge before this one.
- The exemption on the Needs lines is this package's own edit, and it is what decides whether the dependency is visible.

Smallest change: hold this pull request until both roadmaps are open roadmap pull requests ahead of it, or are on main. Then:
- move onto each section's Needs line the sections of these two roadmaps that its layer's Dependencies paragraph already lists for it, in the signed form (`ActivationOfProjectedProducts §§3.7 and 3.8`);
- drop the exemption from the Conventions bullet;
- check each citation again against those heads;
- name both roadmaps in the merge-order paragraph.

No statement needs to change.

## C01 — The description says every roadmap the README names that is not on main is a consumer, but two of them are its suppliers

The paragraph on dependencies ends: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README names SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts as suppliers throughout, with a supplier-contract subsection each (lines 607 and 626). Neither is on main, and the merge-order paragraph leaves both out. A sentence that would be right: "SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts, which define its basic objects, have no roadmap text yet; this pull request merges after them."

## C02 — The Summary's bank headline asserts more than 5.20 states

In the Summary, the first headline (line 8) ends "whose good wallets are the wallets of states", and the module docstring of `Suggested.lean` repeats this. The statement of 5.20 (line 547) asserts only that a wallet bank exists, as does the collection's `Ready.bank` (its type is that `P.Bank D.extra` is nonempty). The identification of the good wallets comes from the route ("Good wallets are the wallets of states", line 551). Both versions are true, but a reader who compares the headline with 5.20 finds two different statements. One option is to drop the clause from the Summary and the docstring. The other is to say there that the bank the route builds has these good wallets.

## Verified sound

**Adversarial pass** (my own values; one row per sampled section, per headline, and per target a remark touches).

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) secant sign | Y = hold, t = 1, k = charge; peel of one ticket, start −1 | p_post(hold) = 0 ≤ charge − charge = 0; "+t" variant gives 2·charge ≤ 2(−wrate + werr) < 0 when wrate > werr | holds; sign pinned by the Check | none |
| 1.1(d) peeling at a pair | A = noop, empty draw | charge = p_U(foot_U) = 0; reads cold_V(B) ≤ cold_S(B); matches `Cut.Pair.peel` (Peel.lean) | holds | none |
| 1.2(a) peeling a state (headline) | hypotheses vs `Stage.State.peel` | both: Ready, State, Has(A ⊔ B) ⇒ ∃ state V, receipt on A, inequality; A = noop, V = S: cold_S(B) ≤ cold_S(B) | holds | none |
| 1.2(b) surveys | f constant c; r = 1, f = id | block = foot + c@r ≡ foot, price 0; cold(read_1(a, id)) = full(a) = p(foot + β_x@1) = H(foot; β_x) | holds | none |
| 2.3(b),(c) slides | a = ∅, a = {t}, d = 0 | bid 0 for foot; d·wrate + werr = linearity; at d = 0 price 0 ≤ we(a) | holds | none |
| 2.4(a),(b) | hypotheses vs `dpi`, `light`, `light_lower` | identical (A@0 = A, G good, G@0 ≤ A + x ≤ G@0, y live at A); window at (−1, 0) has width 2we(a) ≥ 0 | holds | none |
| 2.4(c) (headline) | φ injective; φ = 0 at start({r} ∪ s′), e(r) = log 2; φ = id | p = 0, both sides H(G; x − y); bid −0.693147, conclusion log 2 ≤ H(G; x − y); φ = id forces p ≥ 0 | holds | none |
| 2.5(b)–(e) | hypotheses vs `Sound.bundle`, `bundle_diag`, `shadow`, `image`; x = y in (c) | no-hero, disjointness, vol ≤ M as stated; LHS H(0) = 0 ≤ wr + 3we + 7fee, which is ≥ wr + we ≥ wire ≥ 0 | holds | none |
| 3.6(d) panels | n = 2 | bound = max(cold A, cold A² − cold A) ≥ cold A = LHS; equality iff 2cold A ≥ cold A² | holds | none |
| 3.7 press | vs `Press`, `Press.fines`, `Fit` | rate img ? b : wr − b; err = G(loss + we + dust) ≥ loss + 5we + dust needs G ≥ 5; six fit clauses match | holds | none |
| 3.8(a) tiles | kernel/image depths vs `film_eq`, `tile_le`; kernel freezing src@(−1) with K empty | (0, 1) and (−1, 0) match; src@(−1) does not dominate src@1 for nonconstant src | holds; variant excluded | none |
| 3.9(b) switches | i = j; i ≠ j vs `Fit.swap` | Lean quantifies all i, j; i = j is the trivial switch | holds | none |
| 3.10(c) minted tickets | kernel, image; rates swapped | b + d(wr − b) + we ≤ … + 2we; −wr + we + (d+1)b ≤ score + db + 2we ⟺ b ≤ score + wr + we; swap: 2b + 2we < wr − we possible | holds | none |
| 3.11(c),(d) absorption | kernel and image budgets | p(rest) + wr + we + dust − full ≤ wr − b + loss + we + dust ≤ rate + fines; b + 2we ≤ b + fines | holds | none |
| 3.12(c) public signal | y constant; y only live, x = 0 | H(G; x + c) = H(G; x) both ways; live version gives H(G; y) ≤ 0, false when H > 0 | holds; negative control present | none |
| 3.12(f) production (headline) | hypotheses vs `Stage.State.produce` | Ready, State, 2 ≤ n, vol ≤ M, no hero, Has(blueprint^(n+2)) ⇒ ∃ V, s, Production: same | holds | none |
| 4.13 forward-rule Check | (t, b) = (1, −1); fuel at +δ | T(img)@0 from img@1 + f@(−δ) at fee 2dust; with f@δ need b = 1, giving depth 2 | holds | none |
| 4.14(b) deck | vs `boot`, `bootW` | bid p_T(G) + d·rate(fuel) + e·vol I; mode v: q_T(v, G̃) + same terms | holds | none |
| 4.15(b) floor | constants; vol I = 0 | spark + 2vol I + m·rate ≤ charge + 7dust + fee(2vol I) = charge + 8dust + 2vol I/G⁶⁴ ≤ 8fee(vol I); 8dust vs 16dust | holds | none |
| 4.16(b),(d) launch | fees; d = ±1; r = 0 | (d + 2r) + 3r = d + 5r; 16fee + 6dust ≤ 22fee ≤ G·fee; d = −1: 4dust; r = 0: d·dust | holds | none |
| 4.17(c),(d) rebate | general r; r = 0; scale | r·spark − q ≤ gain + r(spark + dues − charge) + 5r·dust ≤ gain + 21r·fee; r = 0: 0 ≤ gain; 21lB ≤ 21l² ≤ G | holds | none |
| 4.18(c) triples | ω bookkeeping | 2 + 2 + 1 = 5 dust; ω + 2vol I − wr + we + 5dust = spark + dues + Σμ − wr + we + 10dust | holds | none |
| 4.19(a),(d) execution (headline) | constants; hypotheses vs `Stage.State.execute` | 10dust + 16fee ≤ 26fee; we(b) + 26fee ≤ G(Σwe + fee(vol K×I)) needs G ≥ 26; vol ≤ H/4, Has same | holds | none |
| 5.20 bank (headline) | vs `Ready.bank`; ht(y) = 1 | `Nonempty (P.Bank D.extra)` from readiness alone; with ht(y) = 1 the empty state has spent 1, so no start | holds | C02 (Summary wording) |
| 5.20 clauses E, P, bank | providers | ActivationOfProjectedProducts §1.1(a), SimultaneousFeasibilityOfPrices §§1.6(c), 3.12(e): no text in the repository; probe gives 3 unresolved citations | no provider in the repository | R01 |

**Supplier citations of the Needs lines** (each item of a Needs line that names another roadmap; last two rows are the citations R01 is about).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | tests, ≤, pull-backs |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12, 5.14 | yes, open head | yes | models price blocks 4.12(a); films add 4.12(e); cuts and post 5.14 |
| 1.2 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12, 5.14 | yes | yes | drafts 5.14(d); deals, sides, receipts, pairs 5.14(e) |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | constant pull-back below every test (1.1(o)); Check only |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.3 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 | yes | yes | linearity 3.8; beam and tray equivalent 4.12(e) |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | f@d ≤ f@e for d ≤ e |
| 2.4 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 | yes | yes | clause (b) only |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 3.9, 4.12, 4.13 | yes | yes | absorption 3.8; 3.9(e); triangle 4.13(d); wires of products 4.13(e) |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §5.15 | yes | yes | diag route, rate + 3err + 7fee; Check only |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 | yes | yes | product draws 3.8; 4.12(a) |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 3.10, 4.12, 5.14 | yes | yes | Model = ready, state, opens (4.12); 3.10 |
| 3.8 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12, 5.14 | yes | yes | feasibility clauses 5.14 |
| 3.9 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.11, 5.14 | yes | yes | motions, switches 4.11(a); 5.14(b) |
| 3.10 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12, 5.14 | yes | yes | proj = H of the I-part 4.12(b) |
| 3.11 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 4.13, 5.14 | yes | yes | 2.4(10); forward 2.6(3); 4.13(a); 5.14(a) |
| 3.12 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12, 5.14 | yes | yes | minusK, minusI, wire 4.12(b)–(c); 5.14(a), (d), (e) |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 5.14 | yes | yes | 2.4(5), (7), (9); 2.6(3) |
| 4.14 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12, 5.14 | yes | yes | rate(dummy α) = vol α, 2.4(4) |
| 4.15 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 2.6, 3.8, 4.13, 5.14 | yes | yes | bounce 1.3(b); trampoline 4.13(b) |
| 4.16 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 5.14 | yes | yes | Forward(α, dust) for vol α ≤ H |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 4.12, 5.14 | yes | yes | mode of a clock mode 2.5 |
| 4.18 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 3.8, 4.12, 4.13, 5.14 | yes | yes | joint move 1.3(a) |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12, 5.14 | yes | yes | 5.14(e)–(f) |
| 5.20 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7, 5.15 | yes | yes | 5.15(a), (b); readiness (2), (3), (5) |
| 5.20 (used, kept off the Needs line) | SimultaneousFeasibilityOfPrices §§1.6, 3.12 | no: accepted board design only | yes, in the design | R01 |
| 5.20 (used, kept off the Needs line) | ActivationOfProjectedProducts §1.1 | no: no text in the repository | not verifiable | R01 |

- Source locators: the library locators of the 15 sampled sections (OAI26lib, 19 files of IPC at commit 25d68c0; every named declaration found, hypotheses and constants compared) and 14 manuscript locators of OAI26TSF at their printed pages (running heads read on pp. 168, 238, 246, 251, 255), all hold; also `Stage.State.produce` (Produce.lean) and `Ready.bank` (Bank.lean).
- Library declarations opened at the pin: Mathlib `Finset.prod_le_prod` with its additive form `Finset.sum_le_sum` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean), `map_div` with additive form `map_sub` (Mathlib/Algebra/Group/Hom/Defs.lean), `AddMonoidHom`; no trace, test with depths, wallet or expedition anywhere in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: every Needs-line item (table above) at the open heads of PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV and SimultaneousFeasibilityOfPricesPartIII; SimultaneousFeasibilityOfPrices §§1.1, 1.4–1.6, 3.11, 3.12, 5.18 in its accepted board design; the comparison in 2.4 against EntropyAndSourceCoding §1.4 at the open head that adds it (the second statement, with B trivial and X, −Y substituted, is the README's inequality).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 129 roadmaps, 614 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, reading PressureLawsAndTaggedPackets, SimultaneousFeasibilityOfPricesPartIII and PressureLawsAndTaggedPacketsPartIV at their open heads. Probe on a copy with the two missing suppliers on 5.20's Needs line: 3 unresolved, dependency check unchanged.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIV/Suggested.lean`: exit 0, no message. The file declares nothing, so there was no `#check` comparison and no padding probe. The five headlines are named in the docstring as not statable, and the reasons hold: no pinned library and no roadmap on main has traces or wallets.
- Filed text: 21 sections compared (board issue 41543, §§1–21 with its scope, notation and "Why it matters" paragraphs); departures: none. Statuses are as filed. The filed §3(a) is carried as the citation of SimultaneousFeasibilityOfPrices §5.18(f). Additions beyond the filed text, all checked true: 2.4(c), the API of 3.6 and of 4.18(a), the Checks and the Examples.
- Copyright: no table, figure or list is reused; `Suggested.lean` declares nothing.

Overlap check: read SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartII, SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProductsPartV and PressureLawsAndTaggedPacketsPartIV (no roadmap on main is close). Shared objects and their owners:
- cuts, deals and the twelve laws at a state: SimultaneousFeasibilityOfPricesPartIII, cited here;
- data processing at a clean start: this roadmap, since SimultaneousArithmeticRealizationPartIV §1.1(d) cites 2.4(c);
- the wallet bank as a structure: not owned here; cited from SimultaneousFeasibilityOfPrices §3.12, and also stated in SimultaneousFeasibilityOfPricesPartII §0.12;
- the order calculus: PressureLawsAndTaggedPacketsPartIV, cited.

"Armed split", "production press", "anchored bid", "peel cut", "secant estimate" and "comparison triple" occur in no other roadmap.

Downstream use: 5.20, the filed headline, applied by SimultaneousArithmeticRealizationPartV according to its filed text. 9 clauses:
- environment E → ActivationOfProjectedProducts §1.1(a), no text in the repository (R01);
- palette P → SimultaneousFeasibilityOfPrices §1.6(c), design only (R01);
- expedition D → SimultaneousFeasibilityOfPricesPartIII §2.5;
- ready → SimultaneousFeasibilityOfPricesPartIII §2.6;
- extra laws → SimultaneousFeasibilityOfPricesPartIII §2.7;
- wallet bank → SimultaneousFeasibilityOfPrices §3.12(e), design only (R01);
- start and good wallets → SimultaneousFeasibilityOfPricesPartIII §5.15(b);
- twelve laws → SimultaneousFeasibilityOfPricesPartIII §5.15(a);
- peel, produce, execute → 1.2(a), 3.12(f), 4.19(d).

Downstream use: 2.4(c), cited by SimultaneousArithmeticRealizationPartIV §1.1(d). 8 clauses:
- trace τ → ActivationOfProjectedProducts §3.6 (R01);
- exact test with depths and ≤ → PressureLawsAndTaggedPackets §1.6;
- good test → ActivationOfProjectedProducts §3.7 (R01);
- live at → ActivationOfProjectedProducts §3.8(d) (R01);
- Bid → ActivationOfProjectedProducts §3.8 (R01);
- H at a foot → ActivationOfProjectedProducts §4.11 (R01);
- φ → Mathlib `AddMonoidHom`;
- φ∘(x − y) = φ∘x − φ∘y → Mathlib `map_sub`.

Source independence: 24 passages compared with 2 sources (15 with OAI26lib, 9 with OAI26TSF), none shared beyond forced formulas and terms (longest common run four words, "fuel at offset −1", OAI26TSF line 12661). Largest share: OAI26lib, 20 of 34 locators. Contents compared with OAI26lib's IPC files: the sections follow groups of files in the order their imports force, while the five layers (the bank's three moves, the bounds they share, and the assembly) are the roadmap's own, and the Needs lines force their order (3.10, 3.11, 4.16 and 4.19 need 1.1; 4.19 needs 1.2; 5.20 needs 1.2, 3.12 and 4.19). Result: independent.

Research link: Layers 1–5 build the wallet bank through which the formal library recasts the proof of Theorem 9.9 "Simultaneous feasibility" of OpenAI (2026, unrefereed), a step of its proof that Tate–Shafarevich groups are finite. This rests on the README's Summary and OAI26TSF Section 9.3 (pp. 238–255).

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for headline 2.4(c), data processing for an arbitrary homomorphism of abelian groups: no refereed source states it, and the OpenAI collection (decision 1) has only its projection case (IPC/DPI.lean, `dpi`). Field: mathematics. The other four headlines (5.20, 1.2(a), 3.12(f), 4.19(d)) and the central notions are carried by the collection at commit 25d68c0 (IPC/Bank.lean `Ready.bank`; Peel, Produce, Execute), which decision 1 covers. Both sources are unrefereed. No cited author matches the pull request's author.

## Not verifiable

- ActivationOfProjectedProducts §§1.1, 2.3, 3.6–3.8, 4.9–4.11, 5.12, 5.13: there is no text in the roadmap repository, and its design is not on the board's main branch. Only its filed text could be read; its section titles match the subjects cited.
- SimultaneousFeasibilityOfPrices was read only in its accepted board design. The cited sections exist there and state what is used, but a design is not the text that will merge.
- 2.4(c) has no counterpart in the collection. I checked its route by hand against the stitch, append and extension rules as the README states them; those rules belong to ActivationOfProjectedProducts.

## Source issues

- none

## For the human reviewers

- Scope: headline 2.4(c) (README line 133), data processing for any homomorphism of abelian groups, is carried by no source; the collection's `dpi` (IPC/DPI.lean) is the projection case. The other four headlines fall under decision 1.
- Order: SimultaneousFeasibilityOfPrices (accepted board design, in the merge order before this roadmap, no pull request) and ActivationOfProjectedProducts (design sent back by its review, not in the merge order) define every headline's objects; SimultaneousFeasibilityOfPricesPartIII cites both as well.
- Ownership: wallets and the wallet bank are also stated in SimultaneousFeasibilityOfPricesPartII §§0.11–0.12 (open, later in the merge order), as belonging to SimultaneousFeasibilityOfPrices; two texts will state them until one cites the other.
- Licence: OAI26TSF and OAI26lib are machine-written and unrefereed, in openai/math under Apache-2.0 with the copyright placeholder unfilled; `Suggested.lean` declares nothing.
