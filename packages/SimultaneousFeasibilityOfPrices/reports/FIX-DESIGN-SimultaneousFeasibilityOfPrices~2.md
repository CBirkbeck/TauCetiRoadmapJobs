# FIX-DESIGN-SimultaneousFeasibilityOfPrices~2: repair of the design after REV-DESIGN-SimultaneousFeasibilityOfPrices

One review, two findings (F01, F02; its own tables call them R01 and R02), three small corrections (C01–C03) and one format note (N01). Every item was checked against the cached OAI26lib files at commit 25d68c0, the filed text and the sibling roadmaps, and every item is applied. Files changed: `packages/SimultaneousFeasibilityOfPrices/design/README.md` and `packages/SimultaneousFeasibilityOfPrices/design/plan.json`. `sources.toml` is unchanged: no new source is cited.

## F01 (P2) — applied

Verified: in OAI26lib Inv/Atom.lean, `Book.atoms` is the image of the trades under `Trade.atom` together with the parts of the joints, and `joint_atom` puts every block of a joint among the atoms at its mode.

4.15 Check: "A book whose only trade is cash(d, x)…" → "A book with no joint whose only trade is cash(d, x)…", plus the negative control: one joint at v with a block A ≠ nil gives atoms(v) = {nil, A} and Π ~ A. The plan.json test "cash atom" was repaired the same way.

## F02 (P2) — applied

Verified: the filed text says that every Lean statement it restates is proved in the collection's Lean development (filed.md line 15). In the cached files of every Locators entry of the six sections, every listed declaration is declared (`theorem`/`def`/`structure`…), and none of the 26 files contains `sorry`, `admit` or `axiom`. Those files are Inv/Scale, Inv/Spacing, API/{Slots, Spine, Dot, Sums, Good, Reindex, Same, Pile, Functor, Tap, Mix, Distribute, Fusion, Empty, Wiring, Tape, Scene, DPI, Clamp, WalletSlots}, Price/Marginal, Inv/Wallet, Inv/Probe and Inv/Atom. This includes the ten files the review had not read.

Change: the Locators lines of 1.5, 2.8, 2.9, 2.10, 3.11 and 4.15 now end their OAI26lib list with "; proved in the collection's Lean development", as 1.1, 1.2, 1.21, 4.14, 4.16, 4.17 and 5.18–5.20 do. Lines that stay without the phrase: 1.3, 1.4, 1.6, 1.7 and 3.12 (status "definitions", as filed) and 3.13 (recalled without a status, as filed).

## Small corrections and the format note (applied; none disputed)

- **C01.** The paragraph of `## Scope and ownership` on stitching now says that ActivationOfProjectedProducts also treats stitching, in the section on stitching of its first part, for the flow of a kit (a case of 1.21). It adds that the definition and its closure laws are owned here, where 1.3 first needs them, and that ActivationOfProjectedProducts cites them as 1.21. Checked: that roadmap is a board package at the triage stage (its target.md, FT2, plans "the closure laws of stitching"). It is not on main, in an open pull request or in the merge order, so the notion stays here (it moves down).
- **C02.** Forward pointers restored in prose. In 3.13: the inventory theorem stands in SimultaneousFeasibilityOfPricesPartII, the section the family numbers 17, clause (e); the seal is in its clauses 7(e) and 17(d); the bank of a ready expedition is in SimultaneousFeasibilityOfPricesPartIV, section 20; readiness is in SimultaneousFeasibilityOfPricesPartIII, section 6. In 5.20: the library's counterpart of the triangle inequality is in SimultaneousFeasibilityOfPricesPartIII, clauses (c)–(d) of section 13. Each was checked against those packages' filed texts (Part III §13(c) "Triangle", §13(d); Part III §6 readiness; Part IV §20). They are written without a `§` sign, because the Conventions read a bare "§n" as this roadmap's own section; they add no need and no edge (both gates below are unchanged).
- **C03.** Summary, fourth headline: "with a finite alphabet of at least two elements for each colour" → "when the signals of each colour take values in a finite abelian group with at least two elements", with the colour projection defined in a clause. This is exactly the hypothesis of 1.1(f). 1.1(f) itself is unchanged.
- **N01.** A Conventions bullet *Names used elsewhere* was added beside *Two banks*. It says that stamps, tapes, menus, tickets, books, tolls, bills and Has are this roadmap's own (1.7, 2.10, 3.11, 4.14), and that PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartXI use some of these words for other objects. Checked at their heads:
  - PartII has tapes, Has, bills and books in 1.5, menus in 2.7, and stamps and tolls in 3.10.
  - PartXI has stamps and tapes in 2.5 and tickets in 2.6 and its Conventions.
  - The base roadmap defines tickets (exact tests at the archimedean places) and a function toll. It is a supplier here, so it is named too.
  - "pile", which the note lists, occurs in neither of the two roadmaps the note names, so it is not named.

## Checks

Dependency check (after the edits), in full:

    candidate: SimultaneousFeasibilityOfPrices is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 109 roadmaps, 497 edges, 0 problem(s)

No UPWARD or CYCLE line. Section check (after the edits), in full:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both outputs are identical to the run before the edits. Citation resolver: one lead, `ConvexAnalysisAndDuality §1.5`. That is the planned addition `gap:convex-set-alternatives` (expected id, listed under its supplier in `## Exact supplier contracts`), so it is no defect at the design stage.

Lean: a design has no `Suggested.lean`, so there was no `#check` pass and no elaboration. No gate failures were listed for this round.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.15 Check, no joint | trades = {cash(d, x)}, joints = ∅ | atoms(v) = image{nil} ∪ ∅ = {nil}; Π over one index ~ nil ⊔ (empty product) ~ nil | true | F01 |
| 4.15 Check, one joint | joint (v, [A]), A = c.tap(1, f) on the context of a seed of the cabinet | Clamp(A, M): starts 0, depth 1 ≤ M; 1 block ≤ M; 1 slot ≤ M^5; atoms(v) = {nil, A}, 2 ≤ M^3; atoms(v′) = {nil} for v′ ≠ v; Π ~ nil ⊔ A ~ A | true; the old Check fails here | F01 (negative control) |
| plan.json 4.15 test | same two instances | {nil}; {nil, A} | true | F01 |
| Summary, counting (C03) | A_c = ℤ/2, S = {s : c}, S′ = {s′ : c, t′ : c′}, F(x) = (x, 0); A_c trivial, 2 → 1 slots | F injective, F∘e_c = e_c∘F, F∘e_c′ = 0 = e_c′∘F; counts 1 ≤ 1, 0 ≤ 1. Trivial A_c: 2 > 1, excluded by ≥ 2 elements | agrees with 1.1(f) and its Checks | C03 |
| Six "proved" status phrases (F02) | Inv/Spacing.lean: `H_eq`, `grain` (the chain J, l, L^32, G^32, M^64, T, F, R, H ≥ 10^6-th powers), `H_pos`…`B_pos`; Atom.lean: `atoms_card`, `trade_probe`, `pi_size` | each declared with a proof term; 0 occurrences of sorry/admit/axiom in 26 files | status as filed | F02 |
| 3.13 / 5.20 pointers (C02) | Part II §17(e), §7(e), §17(d); Part III §6, §13(c)–(d); Part IV §20 in their filed texts | Part III §13(c) "Triangle: H_τ(G; x − x′) ≤ H_τ(G; z − x) + H_τ(G; z − x′) + p_τ(A + z@(−1))", (d) its translated form; Part IV §20 "the sixteen hypotheses of Part III §6" | pointers true | C02 |
| Scope, stitching (C01) | ActivationOfProjectedProducts target.md FT2 | plans "If T is stitched from X and an exact Y, then Q(v, a + b, T) ≤ Q(v, a, X) + Q(cold, b, Y), with the closure laws of stitching" | consistent with "a case of 1.21, with its own price inequality" | C01 |
| Names used elsewhere (N01) | grep of the three roadmaps at their heads | tape (PartII 1.5, PartXI 2.5), menu (PartII 2.7), toll (PartII 3.10; base 4.x function), stamp (PartII 3.10, PartXI Conventions), ticket (base 1.9, PartXI), pile: 0 hits | true without "pile" | N01 |

## Answer to the question for the author

1.1(f) is the design's own addition, not filed. It is the general form of 1.1(b), stated so that the counting is not narrower than OAI26TSF Definition 9.8 (finite modules over a finite commutative ring for each type). No section of this design uses it, and it was not changed beyond the Summary's wording (C03).

## Beyond the filed text

- The negative-control half of the 4.15 Check (a joint's part counts as an atom).
- The Conventions bullet *Names used elsewhere* (N01).
- The clause of `## Scope and ownership` naming ActivationOfProjectedProducts' section on stitching and saying it cites 1.21 (C01).

The forward pointers of C02 are carried from the filed §§13 and 20, not added.

## For the maintainer

- ActivationOfProjectedProducts, when designed, should cite SimultaneousFeasibilityOfPrices 1.21 for stitching and its closure laws, not plan them again.
- No name that other roadmaps cite changed: no section id, heading or proposed name moved.
- The text names the later parts' sections in the family's numbering (17(e), 7(e), 17(d), 20, 6, 13(c)–(d)). If their designs number them differently, those pointers follow.
- Ownership against open pull requests was checked only for the like-named objects of N01 (PressureLawsAndTaggedPackets, PartII and PartXI at their heads). No construction was added.
- No passage of the review was suspicious.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §5 The tower of scales | 1.5 | same; its Locators now carry the filed status "proved in the collection's Lean development" (F02) |
| §8 Slot lists, bags and sums | 2.8 | same; status as filed restored (F02) |
| §9 Same blocks, piles, reindexings | 2.9 | same; status as filed restored (F02) |
| §10 Tapes, scenes, clamps, data processing | 2.10 | same; status as filed restored (F02) |
| §11 Stamps, ports, wallets, availability, moves | 3.11 | same; status as filed restored (F02) |
| §13 The inventory theorem, recalled | 3.13 | reworded: the filed pointers to Part II §17(e), §7(e), §17(d), Part IV §20 and Part III §6 restored in prose (C02) |
| §15 Probes and atoms | 4.15 | same; status as filed restored (F02); the corrected Check is the design's own, not filed (F01) |
| §20 Discrepancy and risk | 5.20 | reworded: the filed pointer to Part III §13(c)–(d) restored in prose (C02) |
| Scope paragraphs ("Owned elsewhere": ActivationOfProjectedProducts Part I §3(d)) | Scope and ownership, 1.21 | reworded: the statement is carried as 1.21 (unchanged); the scope now names that section and says it cites 1.21 (C01) |
