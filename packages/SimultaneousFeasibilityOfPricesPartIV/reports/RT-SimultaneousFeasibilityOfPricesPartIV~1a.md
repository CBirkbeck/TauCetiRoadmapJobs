<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45008#issuecomment-8055719250 -->
Red team round 1 pass a (claude) of 15f9b49

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (OAI26TSF at Definitions 8.3, 9.20 with (9.1), 9.24, the passages of pp. 251, 252, 254 and 255; OAI26lib at Bank, DPI, Peel, Plank, Produce and Execute), none shared beyond formulas; largest share OAI26lib, 20 of 34 locators; it has no table of contents; contents compared with OAI26TSF Section 9.3: Layers 1, 3 and 4 come in the order of Definition 9.20, Definition 9.24 and the passages on a split, the first place being forced by the needs of 3.10 and 4.19 on Layer 1, and Layers 2 and 5 have no counterpart: independent.

**Research link:** the bank of 5.20 is the input of the inventory theorem, which the formal proofs accompanying OpenAI's 2026 preprint on the finiteness of Tate–Shafarevich groups (OAI26TSF, Theorem 9.9) use for that result and for two results on elliptic L-functions; rests on the README Summary and on OAI26TSF Section 9.3.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for the OpenAI collection, which carries 5.20, 1.2(a), 3.12(f) and 4.19(d) by declaration; 2.4(c) generalises its `dpi` from a projection to a homomorphism and has no declaration there. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The *Needs:* lines of all twenty sections leave out the sections of SimultaneousFeasibilityOfPricesPartIII that their statements and routes use, although that roadmap is now an open roadmap and the section check accepts its citations

   A reader, and the tools that read the *Needs:* lines section by section, see for example that 5.20 needs only "§§1.2, 3.12 and 4.19" (README line 560), while its statement is about an expedition, readiness, the extra and the wallets of states, that is SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15, and its route cites §5.15(a) and (b). The same holds for every section: 1.1 uses §§3.8, 4.12 and 5.14 there and its *Needs:* line (line 72) names only PressureLawsAndTaggedPackets §1.6; 4.15 uses §§1.3, 2.4, 2.6, 4.13 and 5.14 and its line (line 428) names only §§4.13 and 4.14 of this roadmap. The Conventions bullet "Needs lines and Dependencies" (line 33) makes this a rule of the README. The reason for the rule no longer holds for Part III: it was written when no roadmap of that name could be read, and SimultaneousFeasibilityOfPricesPartIII is now an open roadmap whose head has every cited section (table below). I tested the repair on a copy of the README: with "SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15" added to the *Needs:* line of 5.20, the section check reports 0 findings and lists SimultaneousFeasibilityOfPricesPartIII among the roadmaps it read at their open heads; the dependency check is unchanged (0 problems).

   Smallest repair: on each *Needs:* line add the sections of SimultaneousFeasibilityOfPricesPartIII that the layer's Dependencies paragraph already lists for that section, in the signed form used there (`SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14`), marking the two that only a Check uses (§5.15 in 2.5) as the Dependencies do; and reword the Conventions bullet so that it speaks only of SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts, whose sections stay in the Dependencies until those two roadmaps can be read (see "Not verifiable"). Nothing else changes: the Dependencies paragraphs are already complete (I compared them with the citations in each section's text for 1.1, 2.4, 2.5, 3.11, 4.15, 4.18 and 5.20 and found nothing missing).

**Summary.** One finding (P2), two small corrections, no format note. Every inequality, constant and Check of the README was recomputed and holds; every cited section of the suppliers exists and states what is used; all 20 library locators and all 14 manuscript locators resolve; the filed text is carried without departure. The one finding is about the *Needs:* lines, which leave out the sections of SimultaneousFeasibilityOfPricesPartIII although that roadmap can now be cited there.

## C01 — The comparison of 2.4 names "statement (ii)" of a section whose statements carry no numbers

In the Comparison of 2.4 (line 140) the Shannon statement is called "statement (ii) of the section on entropy inequalities for products of independent labels in groups". At the head of PressureLawsAndTaggedPacketsPartV that section is EntropyAndSourceCoding §1.4, "Entropy of products of independent labels in groups", and its two statements are bullets without labels; "(ii)" occurs nowhere in it. The statement meant is its second one, H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X) for independent B, Y, X; with B trivial and X, −Y in the places of Y, X it reads H(φ(X − Y)) + H(X) ≤ H(φ(X)) + H(X − Y), as the README says (recomputed; true, since H(X − Y | φ(X − Y)) ≥ H(X − Y | φ(X), Y) = H(X | φ(X))). Write "the second statement of EntropyAndSourceCoding §1.4, the section … that PressureLawsAndTaggedPacketsPartV adds".

## C02 — The notation X̃ is attributed to ActivationOfProjectedProducts §3.7, which does not have it

In the Conventions bullet "Tests and traces" (line 36), "X̃ is X read as a test at the port of a mode v, and q_τ^v(X̃) its price at v (ActivationOfProjectedProducts §3.7)" gives one locator for two things. The price q_τ(v, ·) is §3.7 there; the reading X̃ of an exact test at the port of a mode is fixed in the Conventions of SimultaneousFeasibilityOfPricesPartIII (bullet "Tests"), which is also where the filed text places it (board issue 41543, Notation). The design of ActivationOfProjectedProducts has no such notation. Cite SimultaneousFeasibilityOfPricesPartIII, Conventions, for X̃ and keep §3.7 for the price.

## Supplier citations of the *Needs:* lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | reads, exact tests, sums, ≤, "S ≤ S + T" |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | clause (o): a test pulled back along a constant map is ≤ every test (Check only) |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as 1.1 |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes | exact reads into any type, so F and F′ of 2.4(c) need no finiteness |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o): exact(d, f) ≤ exact(e, f) for d ≤ e, used for y@(−1) ≤ y@0 |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as 1.1 |
| 1.1–5.20 (text and Dependencies) | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4–2.7, 3.8–3.10, 4.11–4.13, 5.14, 5.15 | yes, open head | yes | every clause cited was read: 1.3(a), (b); 2.4(4), (5), (7), (9), (10); 2.6(1), (3), (5); 3.9(e); 4.11(a); 4.12(a)–(c), (e); 4.13(a), (b), (d), (e); 5.14(a), (b), (d)–(f); 5.15(a), (b). Not on a *Needs:* line: R01 |
| 1.1–5.20 (text and Dependencies) | SimultaneousFeasibilityOfPrices §§1.1, 1.4–1.6, 3.11, 3.12, 5.18 | only in the board's design of that roadmap | yes, there | see "Not verifiable" |
| 1.1–5.20 (text and Dependencies) | ActivationOfProjectedProducts §§1.1, 2.3, 3.6–3.8, 4.9–4.11, 5.12, 5.13 | only in the board's design of that roadmap | yes, there | see "Not verifiable" |

## The adversarial pass

`Suggested.lean` declares nothing (its namespace is empty), so the table of Lean declarations has no row. The bold targets of the README:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) secant, sign | t = 1, Y = hold; peel of one ticket with start −1 | k = charge gives p(hold) ≤ 0 = p(hold); with "+" it gives 0 ≤ 2·charge, charge ≤ −wrate + werr < 0 | holds; Check separates the sign | none |
| 1.1(d), 1.2(a) peeling | A = nil; A, B read blocks | cold_V(B) ≤ cold_S(B); full(a) + cold_V(read b) ≤ cold_S(read a ⊔ read b) | holds; matches peel of the bank (SimultaneousFeasibilityOfPrices §3.12(e), design) | none |
| 2.3(b), (c) slides | a = ∅; one ticket; d = 0 | bid 0 for the foot; d·wrate + werr; price 0 ≤ we(a) | holds | none |
| 2.4(b) lights | (s, d) = (−1, 0); d < s | upper −wr + we + h, lower h − wr − we, window 2we ≥ 0; d < s excluded by hypothesis (extension cost (d − s)·h would be negative) | holds | none |
| 2.4(c) data processing | φ = id, φ = 0, φ injective; start trace with s = {r}, e(r) = log 2 | id: p = 0 is a bid, equality; 0: 0 ≤ H(x − y) + p, p ≥ −H(x); bid −0.693147 gives log 2 ≤ H(x − y); stitch depths 1 + (−1) = 0 and 1 + 0 = 1 | holds; route checked step by step against the stitch rule (depths add) | none |
| 2.5(c), (d), (e) | x = y in (c); one-slot bundle | 2(wr + we) + (−wr + we) + 7fee = wr + 3we + 7fee; (wr + 3we + 7fee) + (−wr + we + h) = h + 4we + 7fee; (wr + we) + (−wr + we + h) = h + 2we; x = y: 0 ≤ right side | holds; equals the library's constants 3, 7, 4, 2 | none |
| 3.6(d) | n = 2, cold A = 1, cold A² = 1.5 and 2.5 | loss 0.5, bound 1 = cold A; loss 0, bound 1.5 ≥ 1 | holds | none |
| 3.7(b) fines | G ≥ 26 | G·(loss + we + dust) ≥ loss + 5we + dust | holds | none |
| 3.10(c), (d) | kernel d = 1, d = −1; image d = −1 | kernel: d·wr + we + (1 − d)·b = b + d(wr − b) + we; image: −wr + we + (d + 1)b ≤ score + d·b + 2we by b ≤ score + wr + we; (d): (full − score + loss) + (score + d·rate + 2we) − full = loss + d·rate + 2we ≤ d·rate + fines | holds | none |
| 3.11(c), (d) | i ≠ j | (full − b + loss) + wr + we + dust − full = (wr − b) + loss + we + dust ≤ rate + fines; b + 2we ≤ b + fines | holds | none |
| 3.12(c), (d) | y constant; x constant with y only live | H(x + c) = H(x); live-only version gives H(y) ≤ 0, false; kernel wr + 3we + 7fee, image b + 4we + 7fee, both ≤ budget as fines ≥ 5we, G ≥ 7 | holds | none |
| 4.13 Check, fuel depth | (t, b) = (1, −1) and (1, 1) | T@0 at fee 2dust from f@(−δ); with +δ the translate lands at depth 2 | holds | none |
| 4.15(b) floor | vol I = 0 | spark + vol I + m·rate ≤ charge − vol I + dust + (dust + 2vol I/G⁶⁴) + 6dust, so spark + dues ≤ charge + 8dust + 2vol I/G⁶⁴ ≤ 16fee(vol I); trampoline constants ℓ = fee(2vol I), 3ε = 6dust agree with SimultaneousFeasibilityOfPricesPartIII §§1.3(b), 4.13(b) | holds | none |
| 4.16(a)–(d) | r = 0; d = ±1 | fees (d + 2r) + 3r = d + 5r; (d): 16fee + (d + 5)dust ≤ 22fee(vol I) ≤ purse as G ≥ 22 | holds | none |
| 4.17(b)–(d) | r = 0; B ≤ l, Σwt ≤ l | 16r·fee + 5r·dust ≤ 21r·fee; 21·B·l ≤ 21l² ≤ G (G ≥ l¹⁰²⁴, l ≥ 10⁶) | holds | none |
| 4.18(c) | bookkeeping of ω | 2 + 2 + 1 = 5 dust; third bid ω − wr + we + dust + 2vol I + 4dust = spark + dues + μ₁ + μ₂ + μ₃ − wr + we + 10dust; left χ = left d₃ + left d₁, right χ = d₄ − d₂ | holds | none |
| 4.19(a)–(d) | — | 10dust + 16fee ≤ 26fee; we(b) + 26fee(vol I) ≤ G·(Σ errors + fee(vol(K × I))); the Execution inequality of SimultaneousFeasibilityOfPrices §3.12(c) (design) is met term by term with alt = W | holds | none |
| 5.20 | shared root of height 1 | spent of the empty state = ht(y) = 1 ≠ 0; clause (5) of readiness makes it 0 | holds; the five fields of the bank are met by 5.15(b), 5.15(a), 1.2(a), 3.12(f), 4.19(d) | none |

Headline theorems (README Summary and Conventions): the bank (5.20), peeling (1.2(a)), production (3.12(f)), execution (4.19(d)), data processing (2.4(c)). None is statable at the pins: the pinned Mathlib and Tau Ceti have no trace, test, wallet or expedition (the library near-match list is empty, and I found no such carrier by object). The module docstring names all five with what each lacks. No padding: the file declares nothing.

Dependency check: `depcheck: 125 roadmaps, 566 edges, 0 problem(s)`.

Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)`; `sections: 0 finding(s) against 3a07f093a56d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The pull request changes only the package's folder (README.md, Suggested.lean, additions.json, metadata.toml and the package's report); `additions.json` is empty and the README has no gap.

Source independence: 12 passages compared with 2 sources (OAI26TSF at Definitions 8.3, 9.20 with (9.1), 9.24, the passages of pp. 251, 252, 254 and 255; OAI26lib at Bank, DPI, Peel, Plank, Produce and Execute), none shared beyond formulas; largest share OAI26lib, 20 of 34 locators; it has no table of contents; contents compared with OAI26TSF Section 9.3: Layers 1, 3 and 4 come in the order of Definition 9.20, Definition 9.24 and the passages on a split, the first place being forced by the needs of 3.10 and 4.19 on Layer 1, and Layers 2 and 5 have no counterpart: independent.

Research link: the bank of 5.20 is the input of the inventory theorem, which the formal proofs accompanying OpenAI's 2026 preprint on the finiteness of Tate–Shafarevich groups (OAI26TSF, Theorem 9.9) use for that result and for two results on elliptic L-functions; rests on the README Summary and on OAI26TSF Section 9.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for the OpenAI collection, which carries 5.20, 1.2(a), 3.12(f) and 4.19(d) by declaration; 2.4(c) generalises its `dpi` from a projection to a homomorphism and has no declaration there. Field: mathematics. No cited author matches the pull request's author.

## Verified sound

- Declarations read: 0 (the Lean file has none; its docstring and its one import, which exists at the pin, were read). Targets read: 20 sections with their 66 lettered clauses, and all 26 Checks and 9 Examples recomputed (table above); none false, none vacuous.
- Locators verified: 14 of 14 in OAI26TSF (printed pages equal the positions: Definition 8.3 p. 168, Theorem 9.9 p. 238, the two passages and Definition 9.16 p. 240, the score bound p. 241, Section 9.3 from p. 242, Definition 9.20 and (9.1) p. 246, Definition 9.24 p. 249, (9.3) and two passages p. 251, p. 252, two passages p. 254, p. 255); 20 of 20 in OAI26lib: every declaration name of every Locators line exists in its file at the cited commit (29 files read), and the statements of `secant`, `Pair.peel`, `dpi`, `light`, `light_lower`, `Sound.bundle`, `Sound.bundle_diag`, `Sound.shadow`, `Sound.image`, `pulse`, `image_score`, `public_add`, `Cut.Feasible.pass`, `floor`, `launch`, `lift`, `hot`, `gain`, `rebate`, `hybrid`, `estimate`, `Stage.State.produce`, `Stage.State.execute` and `Ready.bank` agree with the README, hypotheses and constants included.
- The six comparisons of "Comparison with the manuscript" were read against the manuscript (scores b and −r + b, rates r − b and b, the depth table, fuel at offset −1 with a full dummy, step 4 by the lower bound of (9.1)); all are accurate.
- Sibling citations checked: 6 on *Needs:* lines and, in the text and Dependencies, 27 clauses and 4 whole sections of SimultaneousFeasibilityOfPricesPartIII at its open head; SimultaneousFeasibilityOfPricesPartII §5.17(e) (the inventory theorem) exists at its open head; Mathlib `AddMonoidHom`, `map_sub` and `Finset.sum_le_sum` exist at the pin in the files named.
- Ownership: the trace-level statements this roadmap says it owns (2.4(a), 2.4(c), 3.12(c), 4.18(a)) are stated by no roadmap on main, open or on the board that I could read; the data-processing bound of SimultaneousArithmeticRealizationPartIV (design, 1.1(d)) is at a clean start and is the instance the README says it is.
- Filed text: 21 sections compared (board issue 41543, §§1–21, with its scope, notation and "Why it matters" paragraphs); departures: none. The filed §3(a) is carried as the citation of SimultaneousFeasibilityOfPrices §5.18(f); the filed "§7(b)" in the route of §11(c) is the plain slip for §10(a), corrected in 3.11; statuses are as filed (the sections filed without "proved in the collection's Lean development" carry none); 2.4(c), the API of 4.18(a), the Checks and Examples are additions and are true.

## Not verifiable

- The sections of SimultaneousFeasibilityOfPrices and of ActivationOfProjectedProducts. Neither roadmap is on main, an open roadmap, or in the merge order; each exists as a design on the board. I read both designs: every section id the README cites exists there with the subject named, and the clauses used (SimultaneousFeasibilityOfPrices §§1.4(a)–(c), 1.5(a), 1.6(c), 3.11(a)–(d), 3.12(a)–(e), 5.18(a), (b), (f); ActivationOfProjectedProducts §§2.3(d), 3.7(b)–(d), 3.8(a), (c)–(e), 4.9(b), (c), 4.10(b)–(e), 4.11(a)–(d), 5.12(d), 5.13(c)) state what is used. A design is not the final text: the ids are to be checked again when those roadmaps are packaged.
- 2.4(c) has no formal counterpart: the library's `dpi` is stated for the projection of K × I. I checked the route by hand against the bid, stitch and append rules of ActivationOfProjectedProducts §§3.8 and 4.11 (design); it uses nothing of the projection beyond additivity.
- Nothing was elaborated (no Lean build is allowed in this pass, and the file has no declaration).

## Source issues

- none

## For the human reviewers

- Merge order: the README's basic objects are defined in SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts, which are board designs and absent from the merge order; this roadmap cannot be read on main before both.
- Licence: both sources are in the repository openai/math under Apache-2.0 with an unfilled copyright line (the package's `sources.toml`, `version_note`); the README restates the library's statements, and `Suggested.lean` declares nothing.
- Wallets and wallet banks are also stated in Layer 0 of SimultaneousFeasibilityOfPricesPartII (sections 0.11 and 0.12 at its open head), which says they belong to SimultaneousFeasibilityOfPrices; two texts will state them until one cites the other.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "15f9b49f44a290e6349efc20c396fa090066fc85", "job": "RT-SimultaneousFeasibilityOfPricesPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
