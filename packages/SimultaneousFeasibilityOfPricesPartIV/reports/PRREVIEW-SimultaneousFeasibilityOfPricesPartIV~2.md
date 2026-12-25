# Review of SimultaneousFeasibilityOfPricesPartIV (pull request #8871 at 28c2280)
**Verdict:** accepted

**Summary.** Possibly out of scope: headline 2.4(c), data processing for an arbitrary homomorphism, is stated by no source; the OpenAI collection has the projection case only. Accepted: this report has no finding. The fifteen sampled sections and the five headlines agree with the collection's declarations (hypotheses and constants compared), the manuscript locators hold at their printed pages, every Needs-line citation resolves at the suppliers' open heads, and the constants I recomputed are right. The earlier finding on the two suppliers without roadmap text is deferred and stands; the two earlier small corrections are repaired. There is one small correction and one format note, neither blocking; the scope of 2.4(c), the order of the family and a licence point are left to the human reviewers.

## C01 — The description's summary block still gives the bank theorem the clause that the README dropped

The block that opens the description says the roadmap "proves that a ready expedition … has a wallet bank for those laws whose good wallets are the wallets of states". The README's first headline (Summary, line 8) and 5.20 (line 547) now assert only that a wallet bank exists, and say separately that the bank built by the route takes the wallets of states as its good wallets; the collection's `Ready.bank` likewise proves only `Nonempty (P.Bank D.extra)`. A reader who compares the block with 5.20 still finds two statements. The block is written from the README, so a new block from this head settles it; the sentence that would be right is "it proves that a ready expedition has a wallet bank for those laws; the bank it builds takes the wallets of states as its good wallets", as the description's own prose paragraph already says.

## N01 — The comparison in 2.4 describes another pull request's change

In the Comparison paragraph of 2.4 (line 140), the Shannon statement is located as the section "which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1". Once both are on main this reads as history. "EntropyAndSourceCoding §1.4, second statement" would name the same place (the section has that id at the head that adds it, and the substitution B trivial, X, −Y for Y, X gives the README's inequality).

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 (description called the two suppliers consumers) — repaired. The description now says: "Two further suppliers define the objects of every headline theorem and are not roadmaps of this repository … This pull request merges after both."
- C02 (bank headline asserted more than 5.20) — repaired in the folder. Summary, line 8: "there is a wallet bank for the extra price laws of D; the bank built below takes the wallets of states as its good wallets"; the module docstring: "the README's route builds it with the wallets of states as its good wallets". The description's generated block was not rewritten (C01 above).

## Deferred findings

- D01 — stands

## Verified sound

**Adversarial pass** (values computed this round; one row per sampled section, per headline and per target a remark touches).

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) secant | t = 1, Y = hold, k = charge; one-ticket peel, start −1 | p_post(hold) = 0 ≤ charge − charge; "+t" form gives ≤ 2·charge ≤ 2(−wrate + werr) < 0 | holds; matches `secant` | none |
| 1.1(d), 1.2(a) peeling (headline) | A = noop; vs `Pair.peel`, `Stage.State.peel` | charge = p_U(foot) = 0, reads cold_V(B) ≤ cold_S(B); Lean: Ready, State, Has(A ⊔ B) ⇒ ∃ state V, receipt on A, inequality | holds | none |
| 2.3(b),(c) slides | a = ∅; a = {t}; d = 0 | bid 0 for foot; d·wrate + werr = linearity; price 0 ≤ we(a); `slide_many`, `slide`, `slide_price` need \|d\| ≤ 1, Sound | holds | none |
| 2.4(c) (headline) | φ = right; φ injective; φ = 0 | `dpi` uses only right(x − y) = right x − right y and "function of"; p = 0, equality; 0 ≤ H(G; x − y) + p with p ≥ −H(G; x) | holds | none |
| 2.5(c),(d),(e) | constants | 2(wr + we) + (−wr + we) + 7fee = wr + 3we + 7fee; + (−wr + we + h) = h + 4we + 7fee; (wr + we) + (−wr + we + h) = h + 2we | holds | none |
| 3.6(d) | n = 2 | bound cold A² − cold A + max(0, 2cold A − cold A²) = max(cold A² − cold A, cold A) ≥ cold A = left side | holds | none |
| 3.7 press, (b) | vs `Press`, `stamp`, `Fit`, `fines` | rate: image b, kernel wr − b; err = G(loss + we + dust) ≥ loss + 5we + dust needs G ≥ 5; G ≥ 26; six Fit clauses equal | holds | none |
| 3.9 rotations, switches | i = j; vs `rotate`, `stable`, `Fit.swap` | Lean: all i, j; freeze fixed, out_i ↦ out_(f i); i = j gives the trivial switch | holds | none |
| 3.10(a),(c),(d) | kernel, image; rates exchanged | kernel d·wr + we + (1 − d)b ≤ b + d(wr − b) + 2we (gap we); image ⟺ b ≤ score + wr + we; exchanged: 2b + 2we vs ≥ wr − we | holds | none |
| 3.11(a)–(d) | kernel and image budgets; vs `burn_peel`, `recover`, `cable` | (full − score + loss) + wr + we + dust − full = (wr − b) + loss + we + dust ≤ rate + fines; b + 2we ≤ b + fines | holds | none |
| 3.12(c),(d) | y constant; y only live; constants | H(G; x + c) = H(G; x); live form forces H(G; y) ≤ 0; 3we, 4we ≤ 5we ≤ fines, 7 ≤ G | holds; `public_add` needs Live 0 y | none |
| 3.12(f) production (headline) | vs `Stage.State.produce` | Ready, State, 2 ≤ n, vol ≤ M, no hero, Has(blueprint^(n+2)) ⇒ ∃ V, s, State ∧ Production: identical | holds | none |
| 4.13 armed split | vs `Arm`, `stamp`, `cut`, `Loaded`, `load`; forward rule | hero, rate wr(a), err we + G·fee; freeze img + f@m + p@1 + z@1, m = −δ; (t, b) = (1, −1): T(img)@0 at 2dust | holds | none |
| 4.14 deck | vs `boot`, `bootW`, `H`, `H_burn`, `foot`, `do_tape` | bid p_T(G) + d·rate(fuel) + e·vol I; mode v with q_T^v; vol I ≤ vol(K × I) ≤ H/4 ≤ H | holds | none |
| 4.15(b) floor | constants; vol I = 0; trampoline at I × I, b = −1 | err ℓ + 3ε = fee(2vol I) + 6dust; spark + dues ≤ charge + 8dust + 2vol I/G⁶⁴ ≤ 8fee(vol I); 8dust vs 16dust | holds | none |
| 4.16(a)–(d) launch | fees; d = ±1; r = 0 | (d + 2r) + 3r = d + 5r; 16fee + 6dust ≤ 22fee ≤ G·fee; d = −1: 4dust; r = 0: d·dust | holds | none |
| 4.17(c),(d) rebate | general r ≥ 0; r = 0; scale | r·spark − q ≤ (r·charge − q_σ) + 16r·fee + 5r·dust ≤ gain + 21r·fee; r = 0: 0 ≤ gain; 21·l·B ≤ 21l² ≤ l¹⁰²⁴ ≤ G | holds | none |
| 4.18(a),(c) triples | vs `Tab`, `match_bid`, `recoup`, `hybrid`; ω | 2 + 2 + 1 = 5dust; joint move: u + vol I + 2dust + v + 2dust, v = vol I; total spark + dues + Σμ − wr + we + 10dust | holds | none |
| 4.19(a),(d) execution (headline) | constants; vs `quote`, `estimate`, `Stage.State.execute` | 10dust + 16fee ≤ 26fee(vol I); we(b) + 26fee ≤ G(Σwe + fee(vol K × I)) for G ≥ 26; vol ≤ H/4, Has((a ⊔ (k ⊔ i)) ⊔ b) | holds | none |
| 5.20 bank (headline) | vs `Ready.bank`; ht(y) = 1 | `Nonempty (P.Bank D.extra)` from readiness alone, good := wallets of states; empty state has spent ht(y), so 1 ≠ 0 without clause (5) | holds | C01 (description only) |

**Supplier citations of the Needs lines.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | reads, tests, ≤, pull-backs |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14 | yes, open head | yes | linearity 3.8; 4.12(a), (e); cut, post, foyer good for the tape 5.14(a) |
| 1.2 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | drafts 5.14(d); deals, sides, receipts 5.14(e) |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | constant pull-back below every test, 1.1(o); Check only |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.3 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | linear tickets; tray and beam each ≤ the other 4.12(e) |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | exact(d, f) ≤ exact(e, f) for d ≤ e |
| 2.4 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | clause (b) |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 3.9, 4.12 and 4.13 | yes | yes | absorption 3.8; 3.9(e); 4.13(a), (d) with 7·fee, (e) |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §5.15 | yes | yes | Check only |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | components of a product draw 3.8; 4.12(a) |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 3.10, 4.12 and 5.14 | yes | yes | Model 4.12; 3.10 gives soundness of an opening |
| 3.8 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14 | yes | yes | feasibility clauses, "no shared slot" 5.14 |
| 3.9 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.11 and 5.14 | yes | yes | motions, switches, "sends" 4.11(a); 5.14(b) |
| 3.10 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14 | yes | yes | proj = H of the I-part 4.12(b) |
| 3.11 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 4.13 and 5.14 | yes | yes | 2.4(10); Forward(α, dust) 2.6(3); 4.13(a); 5.14(a) |
| 3.12 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | 4.12(b)–(c); 5.14(a), (d), (e) |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12 and 5.14 | yes | yes | 2.4(5), (7), (9), (10) |
| 4.14 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14 | yes | yes | rate(dummy α) = vol α, 2.4(4) |
| 4.15 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 2.6, 3.8, 4.13 and 5.14 | yes | yes | bounce 1.3(b), err ℓ + 3ε; trampoline 4.13(b) |
| 4.16 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8 and 5.14 | yes | yes | fee (\|t\| + \|b\|)·dust |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 4.12 and 5.14 | yes | yes | prices at mode(v) 4.12(a) |
| 4.18 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 3.8, 4.12, 4.13 and 5.14 | yes | yes | joint move 1.3(a): u + c + ε + v + ε |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | 5.14(e)–(f) |
| 5.20 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15 | yes | yes | 5.15(a), (b), (c); the extra 2.7 |

- Source locators: the library locators of the 15 sampled sections and of 1.2, 2.4, 2.5, 3.6, 3.8 (OAI26lib, 29 files of IPC at commit 25d68c0, read through the sources service; every named declaration found, hypotheses and constants compared); 14 manuscript locators of OAI26TSF at their printed pages (running heads read on pp. 242, 246, 250, 252, 255, 256; Definition 8.3 at OAI26TSF line 8296, Theorem 9.9 at line 11824, (9.1) at line 12237).
- Library declarations opened at the pin: `Finset.prod_le_prod` with additive form `Finset.sum_le_sum` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean), `map_div` with additive form `map_sub` and `AddMonoidHom` (Mathlib/Algebra/Group/Hom/Defs.lean).
- Cross-roadmap citations resolved: every Needs-line item (table above); the wallet bank's clauses of 5.20 against SimultaneousFeasibilityOfPrices §3.12(b)–(e) in its accepted board design (peel, produce and execute have the hypotheses 5.20 lists); the comparison of 2.4 against EntropyAndSourceCoding §1.4 at the open head that adds it.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 130 roadmaps, 621 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with PressureLawsAndTaggedPackets, SimultaneousFeasibilityOfPricesPartIII and PressureLawsAndTaggedPacketsPartIV read at their open heads. No change outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIV/Suggested.lean`: exit 0, no message. The file declares nothing, so there was no `#check` comparison and no one-tactic probe; the docstring names the five headlines with the carriers each lacks, and no pinned library or roadmap on main has traces, wallets or expeditions. `metadata.toml`: `math.NT`, `core = true`.
- Filed text: 21 sections compared (board issue 41543, §§1–21); departures: none. The filed §3(a) is carried as the citation of SimultaneousFeasibilityOfPrices §5.18(f); the "error" of the filed §12(d) is the fines of 3.12(d), the same quantity. Beyond the filed text, all checked: 2.4(c), the API of 3.6 and 4.18(a), the Checks and Examples.
- Fingerprints: no unit of the folder changes fingerprint; there is no record to read. Copyright: no table, figure or list reused.

Overlap check: read SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartII, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIV and ActivationOfProjectedProductsPartV (no roadmap on main is close); cuts, deals and the twelve laws at a state: SimultaneousFeasibilityOfPricesPartIII, cited; data processing on traces: this roadmap (SimultaneousArithmeticRealizationPartIV §1.1(d) cites 2.4(c); the data processing of SimultaneousFeasibilityOfPricesPartII §0.10(e) is about tables and that of SimultaneousArithmeticRealizationPartII §1.1(e) about flows, other objects); the wallet bank as a structure: SimultaneousFeasibilityOfPrices, cited (D01). "Armed split", "production press", "peel cut", "anchored bid", "comparison triple" and "secant estimate" occur in no other roadmap.

Downstream use: 5.20 (the filed headline; applied by SimultaneousArithmeticRealizationPartV), 9 clauses: environment → ActivationOfProjectedProducts §1.1(a) (D01); palette → SimultaneousFeasibilityOfPrices §1.6(c) (D01); expedition → SimultaneousFeasibilityOfPricesPartIII §2.5; ready → §2.6 there; extra → §2.7 there; wallet bank → SimultaneousFeasibilityOfPrices §3.12(e) (D01); start → SimultaneousFeasibilityOfPricesPartIII §5.15(b); twelve laws → §5.15(a) there; peel, produce, execute → 1.2(a), 3.12(f), 4.19(d).

Downstream use: 2.4(c) (cited by SimultaneousArithmeticRealizationPartIV §1.1(d)), 8 clauses: trace → ActivationOfProjectedProducts §3.6 (D01); exact tests and ≤ → PressureLawsAndTaggedPackets §1.6; good test → ActivationOfProjectedProducts §3.7 (D01); live at → §3.8(d) there (D01); Bid → §3.8 there (D01); H at a foot → §4.11 there (D01); φ → Mathlib `AddMonoidHom`; φ∘(x − y) = φ∘x − φ∘y → Mathlib `map_sub`.

Source independence: 24 passages compared with 2 sources (15 with OAI26lib, 9 with OAI26TSF), none shared beyond forced formulas and terms (longest common run four words, OAI26TSF line 12661); largest share OAI26lib, 20 of 34 locators; contents compared with OAI26lib's IPC files (it has no table of contents): sections follow file groups in the order their imports force, the five layers are the roadmap's own and the Needs lines force their order (3.10, 3.11, 4.16, 4.19 need 1.1; 5.20 needs 1.2, 3.12, 4.19): independent.

Research link: Layers 1–5 build the wallet bank through which the formal library recasts the proof of Theorem 9.9 "Simultaneous feasibility" of OpenAI (2026, unrefereed), a step toward finiteness of Tate–Shafarevich groups; rests on the README's Summary and OAI26TSF Section 9.3 (pp. 242–256).

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for headline 2.4(c), data processing for an arbitrary homomorphism of abelian groups: no refereed source states it, and the OpenAI collection (decision 1) has only the projection case (IPC/DPI.lean, `dpi`). Field: mathematics. The other four headlines and the central notions are carried by the collection at commit 25d68c0 (IPC/Bank.lean `Ready.bank`; Peel, Produce, Execute), which decision 1 covers. Both sources are unrefereed. No cited author matches the pull request's author.

## Not verifiable

- ActivationOfProjectedProducts §§1.1, 2.3, 3.6–3.8, 4.9–4.11, 5.12, 5.13: no text in the roadmap repository (D01); the rules cited from it were taken as the README states them.
- SimultaneousFeasibilityOfPrices: read only in its accepted board design, which is not the text that will merge (D01).
- 2.4(c) has no declaration in the collection; its route was checked by hand, step for step against the proof of `dpi` (IPC/DPI.lean), which uses of `right` only additivity and that it is a function of its argument.

## Source issues

- none

## For the human reviewers

- Scope: headline 2.4(c) (README line 133), data processing for any homomorphism of abelian groups, is carried by no source; the collection's `dpi` (IPC/DPI.lean) is the projection case. The other four headlines fall under decision 1.
- Order: SimultaneousFeasibilityOfPrices (accepted board design, no pull request) and ActivationOfProjectedProducts (no accepted design on the board) define every headline's objects and are on no Needs line; the description says this pull request merges after both.
- Licence: OAI26TSF and OAI26lib are machine-written and unrefereed, in openai/math under Apache-2.0 according to the roadmap's manifest; `Suggested.lean` declares nothing.
