# FIX-DESIGN-SimultaneousFeasibilityOfPricesPartIV~2

Repair of the design after REV-DESIGN-SimultaneousFeasibilityOfPricesPartIV (review of ae3b462). The review has one finding, F01 (its Summary calls it R01), five small corrections and two format notes. Files changed: `packages/SimultaneousFeasibilityOfPricesPartIV/design/README.md` and `design/plan.json`. `sources.toml` is unchanged; no source was fetched.

## F01 (P1) — not actionable in this package: the three suppliers have open board designs that carry every cited id; admitting them to the merge order ahead of this roadmap is the intake's decision, and no edit of this package can do it

**The premise is out of date.** The review says each of the three suppliers is "a filed text with a triage and no design". That is not so. Each has an open `[Design]` pull request on the board, found with `gh pr list` and read at its head with `gh api` (read-only):

- SimultaneousFeasibilityOfPrices: #44417, head f0f96a5. It was opened before this design's pull request.
- SimultaneousFeasibilityOfPricesPartIII: #44463. I read it at 1857d47, the head its own review used, and again at 9b00ea0, the head at repair time. Between the two, only Needs-line forms, some Conventions and some Checks changed; no section or clause this roadmap cites changed.
- ActivationOfProjectedProducts: #44388, head 103f10e.

Each design takes the family's section number as its minor id, as this README's Conventions paragraph "The suppliers' numbering" says.

**Every cited id exists at those heads and states what this roadmap uses.** I compared each of the 141 citations section by section:

| Supplier section | At the head | What this roadmap uses, all found |
| --- | --- | --- |
| SimultaneousFeasibilityOfPrices §1.1 | 1.1 Grids, shapes, … | shapes, Label, homomorphisms and volume (a); slot lists and ⊔ (c) |
| SimultaneousFeasibilityOfPrices §1.4 | 1.4 Blocks, bundles and their prices | ⊔ and copies (a); bundles, read and proj (b); full, diff, proj, rebate, minusK, minusI (c) |
| SimultaneousFeasibilityOfPrices §1.5 | 1.5 The tower of scales | the scale, the same inequalities as here, H, dust, fee (a); nonnegativity (b) |
| SimultaneousFeasibilityOfPrices §1.6 | 1.6 Rolls, coupons and palettes | wt ≥ 0 and Σ wt ≤ l (c) |
| SimultaneousFeasibilityOfPrices §3.11 | 3.11 Stamps, ports, wallets, … | stamps, wr, we (a); wallets, cold blocks, wires, Has (b); Move, Mint (c); native lists always available (d) |
| SimultaneousFeasibilityOfPrices §3.12 | 3.12 Production, execution, … | blueprint, loss, fines = G·(loss + we + dust) (a); Production (b); Execution (c); the twelve laws with core and diag (d); the bank with peel, produce and execute exactly as 5.20 states them (e) |
| SimultaneousFeasibilityOfPrices §5.18 | 5.18 Subadditivity, … | cost(nil) = 0 (a); subadditivity (b); werr, we ≥ 0 (f) |
| SimultaneousFeasibilityOfPricesPartIII §1.3 | 1.3 Trampolines and the bounce | the joint move (a), whose arithmetic matches 4.18(c); the bounce (b) |
| SimultaneousFeasibilityOfPricesPartIII §§2.4–2.7 | machines; expeditions; readiness; quotes | working clauses (4), (5), (7), (9), (10) and Forward; modes of an expedition; readiness clauses (1), (3), (5); the extra |
| SimultaneousFeasibilityOfPricesPartIII §§3.8–3.10 | tickets, stages and states; supplies; soundness | linear, absorbs, sound, state, draws and components; (e) liveness of v − T(f, α, u) at foot + f; soundness of openings |
| SimultaneousFeasibilityOfPricesPartIII §4.11 | 4.11 Exchangeability and values | motions, switches and sending (definition (a)); statement (a) |
| SimultaneousFeasibilityOfPricesPartIII §4.12 | 4.12 The wallet of a stage | films, blocks, beams, wires, the wallet, Model; (a), (b), (c), (e) |
| SimultaneousFeasibilityOfPricesPartIII §4.13 | 4.13 The translator calculus, … | (a) negligible differences; (b) the ready trampoline with c = vol α, ℓ = fee(vol α), ε = 2dust, \|b\| ≤ 1; (d) the fuelled triangle with 7fee; (e) wires of products |
| SimultaneousFeasibilityOfPricesPartIII §5.14 | 5.14 Cuts, drafts and deals | cut data and feasibility, including the separation clause; (a) the post bounds and their fuelled form; (b), (d), (e), (f) |
| SimultaneousFeasibilityOfPricesPartIII §5.15 | 5.15 The twelve laws at a state | (a) the twelve laws; (b) the empty state with spent 0 |
| ActivationOfProjectedProducts §1.1, §2.3 | environments; stitch inequality | (a) an arbitrary number field; (d) stitched tests |
| ActivationOfProjectedProducts §§3.6–3.8 | traces; test values and feet; the order calculus | traces; (b) price ≤ bill and (c) retiming of feet; (a), (c), (d), (e) of the order calculus |
| ActivationOfProjectedProducts §§4.9–4.11 | start traces; savings and steps; entropy at a foot | (b) start values; (b)–(e) of savings and steps (secant bound, publication, enlarging); (a)–(d) of entropy at a foot |
| ActivationOfProjectedProducts §5.12, §5.13 | permutations and seats; rosters | (d) fresh batches off a finite set; (c) a fresh seat at depth t adds t·rate |

**Admission simulation.**

- Set-up: a scratch clone of content at 14af52f, with the three design READMEs committed as `TauCetiRoadmap/<Name>/README.md`, and a scratch ORDER that places ActivationOfProjectedProducts, SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartIII right after PressureLawsAndTaggedPacketsPartIV. The clone was deleted afterwards.
- Section check on this README: 141 findings drop to 0.
- Depcheck: "checked as if placed after SimultaneousFeasibilityOfPricesPartIII", 504 edges, 0 problems.

**No cycle.** No Needs line of the three designs names SimultaneousFeasibilityOfPricesPartIV. Their Downstream consumers sections list this roadmap with the sections it uses:

- SimultaneousFeasibilityOfPricesPartIII: 1.3, 2.4–2.7 (among them 2.4(4), 2.4(10) and 2.6(3)), 3.8–3.10, 4.11(a), 4.12, 4.13(a)–(e), 5.14 and 5.15.
- ActivationOfProjectedProducts: 1.1(a) and 4.10(d).
- SimultaneousFeasibilityOfPrices: 1.4, 1.5, 3.11 and 3.12.

**The review's other option is rejected.** It would plan some thirty supplier sections in this roadmap. Those sections are owned by the three designs (their Scope and ownership sections), and the filed text cites them there ("Part I §12(e)", "Part III §6", "ActivationOfProjectedProducts Part I §1(a)"). Planning them here would duplicate them and turn the family's direction of supply around. The review itself recommends waiting. What remains is the order of admission, which is the intake's decision. Nothing in the README changes for F01.

## Small corrections and format notes

All applied; none disputed.

- **C01.** The Summary's fourth headline now carries 2.4(c)'s hypotheses: φ : F → F′ is a homomorphism of abelian groups, x and y take values in F, and G is good with G@0 ≤ A + x ≤ G@0. This replaces "G = A + x … with A of depth 0".
- **C02.** The last clause of 3.8(b) now reads "and then, for every stage U that S_m models and at which the cut is feasible, the press fits U", and its route names where each clause of the fit comes from.
  - The same pattern was repaired in 4.13(b): "and then, for every sound stage U at which the cut is feasible, the armed split is loaded at U", with the same kind of route.
  - Read without the hypothesis at T, the clause fails. Take root f = root p: the props are then a single root, feasibility does not exclude that, and "loaded" asks root f ≠ root p.
  - The library agrees: OAI26lib IPC/Arm.lean `reload` (module line 193) takes `h.R`, `h.ne` and `h.size` from the load at T, and IPC/Tile.lean `refit` (line 131) takes `h.nh`, `h.size` and `h.hn` from the fit at T.
- **C03, with the pattern repaired.** SimultaneousFeasibilityOfPrices sections were added on every Needs line whose statement uses them:
  - 1.1 and 2.3: §1.4;
  - 2.4: §§1.1, 1.4 and 3.11;
  - 2.5: §§1.1, 1.4, 1.5 and 3.11;
  - 3.8: §3.12;
  - 3.10: §3.11;
  - 3.11: §§1.5 and 3.11;
  - 3.12: §§1.4 and 1.5;
  - 4.13: §§1.4, 1.5 and 3.11;
  - 4.14 and 4.15: §1.5;
  - 4.16: §§1.5 and 3.11;
  - 4.18: §§1.4, 1.5 and 3.11;
  - 4.19: §§1.4 and 1.5.

  The Dependencies paragraphs of Layers 1 and 2, which list supplier sections, were synchronised, and so were the plan's prerequisites.
- **C04.** The 3.12 Check now reads: the kernel budget needs 3we(a) ≤ fines and 7 ≤ G, the image budget needs 4we(a) ≤ fines and 7 ≤ G, and both hold since fines ≥ loss + 5we(a) + dust (3.7(b)) and G ≥ 26.
- **C05.** Scope and ownership now cites the inventory theorem as SimultaneousFeasibilityOfPricesPartII §5.17(e). That is its id in the accepted design on board main, and it matches the filed "Part II §17(e)". The plan's consumer entry carries the same id.
- **N01.** Each layer's Dependencies paragraph now names the sections cited only by Checks or Examples. Besides the six the review lists, a scripted comparison of Checks against Needs found four more: SimultaneousFeasibilityOfPrices §3.12(d) in 2.5, SimultaneousFeasibilityOfPrices §5.18(a) in 3.6, 4.16(a) in 4.13, and SimultaneousFeasibilityOfPrices §3.11(d) in the Layer 5 Examples.
- **N02.** 4.18 gained a route clause for its two API bullets:
  - bids pass to smaller tests and bound the price of a good test (ActivationOfProjectedProducts §3.8(a));
  - G@0 is a retimed foot of price 0 (§3.7(c)) with the bid 0, and it is known from G (§3.8(d)).

  ActivationOfProjectedProducts §3.7 was added to 4.18's Needs line and to the Layer 4 Dependencies sentence on its clause (a). The two bullets are now `api` entries in the plan.

## Checks

Dependency check, after the edits:

    candidate: SimultaneousFeasibilityOfPricesPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 110 roadmaps, 501 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. Two more runs gave the same: against board main's ORDER (which lists SimultaneousFeasibilityOfPricesPartII), 503 edges and 0 problems; in the admission simulation, 504 edges and 0 problems.

Section check, after the edits: 141 findings, every one of the form `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name`, and nothing else (no CYCLE, HELD, NO-NEEDS or UNSECTIONED):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 141 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Per supplier, before → after: ActivationOfProjectedProducts 35 → 36, SimultaneousFeasibilityOfPrices 20 → 47, SimultaneousFeasibilityOfPricesPartIII 58 → 58.
- The 28 new lines are exactly the citations added by C03 (27) and N02 (1). They are what is left of F01: in the admission simulation the count is 0.
- Plan validator (`design.validate_plan`): `[]`. Design summary: 5 layers, 20 targets, 26 tests, 0 gaps.
- A design has no `Suggested.lean`, so nothing was elaborated and no `#check` was run.
- No gate failures were listed for this round.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary headline 4 (= 2.4(c)) | φ = id; φ = 0; F trivial | id: the bid's test A + x@(−1) + x@0 has the reads of A + x = G@0, which is good with price 0, so every bid p ≥ 0 and H(G; x − y) ≤ H(G; x − y) + p. Trivial F: H(G; 0) = 0 ≤ p with p ≥ 0. φ = 0: 0 ≤ H(G; x − y) + p with p ≥ −H(G; x), as in the Check | holds; the same as 2.4(c) | C01 |
| 3.8(b), last clause | n = 0; U with a ticket on the press port; U = T | n ≥ 2 comes from the fit at T and makes ticket_0 exist; separation excludes a ticket on the press port; at U = T the clause is the hypothesis | needs the fit at T, as `refit` does | C02 |
| 4.13(b), last clause | root f = root p; D not ready | props {r}: feasibility holds but loaded fails at root f ≠ root p; D not ready: loaded fails | needs the load at T, as `reload` does | C02 (pattern) |
| 3.12 Check "Constants" | G = 26, we = 1, loss = 0; G = 6 | fines = 26(1 + dust) ≥ 5 ≥ 4 and 7 ≤ 26. At G = 6 the fee term 7fee ≤ 6fee fails for fee > 0, so "7 ≤ G" is needed | true and tests something | C04 |
| 4.18(a) API bullets | X′ = X; G with G@0 = G; G = 0 after a step | p(X) ≤ c from the bid; (G, G, 0) is anchored; (0, 0, 0) is anchored when 0 is a foot (ActivationOfProjectedProducts §4.10(d)) | consistent with the route | N02 |
| Added Needs citations (C03, N02) | 28 citations | each section exists at f0f96a5 or 103f10e with the clause used (table under F01) | resolved at the heads; 0 findings in the simulation | C03, N02 |
| Check-only sentences (N01) | scripted comparison of Checks against Needs | 10 Check-only citations; each is named in its layer's Dependencies paragraph | complete | N01 |
| C05 citation | SimultaneousFeasibilityOfPricesPartII design on board main | §5.17(e) is "The inventory theorem": every palette, extra and wallet bank gives the contract | resolved | C05 |

## For the maintainer

- **Sequencing.** The three designs need to be accepted and placed in the merge order before this one; the simulation's ORDER does that. A re-raise of F01 goes to a human, as the review's own section for the human reviewers asks.
- **The review's question for the author.** At its head, ActivationOfProjectedProducts states liveness and entropy at a foot (§3.8(d), §4.11) for signals into any type. Liveness at a test based on the roots gives support, and support gives a finite range (§§1.2(ii) and 3.8(d)). So 2.4(c) asks nothing more of F than being an abelian group, and no edit was needed.
- **Ids.** No id of this roadmap changed, and no name another roadmap cites changed.
- **Ownership.** No new construction was added, so ownership was not re-searched beyond reading the three supplier designs.

## Beyond the filed text

- Supplier sections added to Needs lines and Dependencies paragraphs: SimultaneousFeasibilityOfPrices sections (C03) and ActivationOfProjectedProducts §3.7 (N02).
- Route sentences for the last clauses of 3.8(b) and 4.13(b), and for the API bullets of 4.18(a). The bullets were already beyond the filed text.
- Sentences naming the Check-only citations in the Dependencies paragraphs.
- The section id of the inventory theorem in Scope and ownership.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (inventory theorem, "Part II §17(e)") | Scope and ownership | same: follows the board's numbering to SimultaneousFeasibilityOfPricesPartII §5.17(e) |
| §1 | 1.1 | same; Needs line extended |
| §3 | 2.3 | same; Needs line extended |
| §4 | 2.4 | same; Needs line extended. The Summary headline restates 2.4(c), which is beyond the filed text |
| §5 | 2.5 | same; Needs line extended |
| §8 | 3.8 | reworded: the last clause of (b) is now visibly under "if the press fits T", which is how the filed "(b) If the press fits T: …; and if S_m models U and the cut is feasible at U, the press fits U" reads; Needs line extended |
| §10, §11 | 3.10, 3.11 | same; Needs lines extended |
| §12 | 3.12 | same; Check "Constants" corrected (C04); Needs line extended |
| §13 | 4.13 | reworded: the last clause of (b) is visibly under "if it is loaded at T", as the filed "(b) If it is loaded at T: …; if U is sound and the cut is feasible at U, it is loaded at U" reads; Needs line extended |
| §14, §15, §16, §19 | 4.14, 4.15, 4.16, 4.19 | same; Needs lines extended |
| §18 | 4.18 | same; route clause for the API bullets; Needs line extended |
| §20 | Layer 5, Dependencies | same; one sentence on the Examples' citation |
