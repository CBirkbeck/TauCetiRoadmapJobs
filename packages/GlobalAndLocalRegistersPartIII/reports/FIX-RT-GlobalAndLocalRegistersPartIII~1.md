# Repair of red-team round 1 on GlobalAndLocalRegistersPartIII

Both reviews (RT-GlobalAndLocalRegistersPartIII~1a and ~1b) accepted the roadmap and raised no finding (no R or F item). They raised three small corrections and four format notes, which overlap in one place. Each note gets a section below. Six are applied, one of them in a corrected form, and one asks for a change only after the HyperfiniteLengthCategories family reaches the roadmap repository.

## RT-GlobalAndLocalRegistersPartIII~1a/C01 (small correction) — applied

Change: the 1.3 *Needs:* line gains "SimultaneousFeasibilityOfPrices §1.2 (for the second Check only)", and its Dependencies sentence gains "and its second Check SimultaneousFeasibilityOfPrices §1.2". The 4.15 *Needs:* line gains "§2.7 (for the first Check only)", and its Dependencies sentence gains "2.7 (for its first Check only)". The same repair is made for 3.13 (Pattern search, below).

Evidence: the second Check of 1.3 cites SimultaneousFeasibilityOfPrices §1.2(c). At the open head (a3ca37f) that clause makes the token catalog's slots the tokens as keys plus the auxiliaries of C. The first Check of 4.15 computes gross_ω(t) = rate_ω(x) from 2.7(b), the fare of an injective tap: res(max(1, 0))·rate_ω(x) = rate_ω(x). Neither addition makes a cycle: SimultaneousFeasibilityOfPrices is earlier in the order, and 2.7 needs no section of Layers 3–4. Each addition sits in the first sentence of its *Needs:* paragraph, the own id before the supplier citations, so the reader keeps it.

## RT-GlobalAndLocalRegistersPartIII~1a/C02 (small correction) — applied differently

Change: "A *link* is not one of the admissible links of KirbyCalculus." → "A *link* (3.12) is not a framed link of KirbyCalculus."

Evidence: KirbyCalculus (an open roadmap) defines framed links in its Conventions, item 2: finite disjoint unions of embedded circles with framings. Its Scope and ownership says only that the admissible links of Habiro–Widmer lie outside it, so the old clause pointed at an object KirbyCalculus does not define. The review's first suggestion would bring in Habiro–Widmer, a work this README does not cite and I have not read. I therefore name the object KirbyCalculus does define, which is the homonym a reader could confuse with a link of 3.12 (an internal additive map of the groups of two beds).

## RT-GlobalAndLocalRegistersPartIII~1b/C01 (small correction) — applied

Change: in Scope and ownership, "GlobalAndLocalRegisters §5.15" → "§5.15(d)". The last bullet now carries the filed locators: "the models of motors and their rolls (the family's §§14 and 16 of that Part)" for GlobalAndLocalRegistersPartII, "the market and the motor of a lab (the family's §10(b)–(c) of that Part)" for GlobalAndLocalRegistersPartIV, and "(the family's §16(d) of that Part)" for GlobalAndLocalRegistersPartV.

Evidence: the filed Scope paragraph gives Part I §15(d), Part II §§14, 16, Part IV §10(b)–(c) and Part V §16(d). GlobalAndLocalRegisters at its open head (7c69287) defines a delivery in §5.15(d), and it cites the same three later Parts in this form in its own Scope and ownership. Each locator is attached only to the object it locates: the abstract markets and the charge of a guard keep the roadmap name alone, since the filed text gives no section for them. `depgraph.supplier_edges` gives the same edges before and after, and the Scope lines give none, so no consumer edge appears.

## RT-GlobalAndLocalRegistersPartIII~1a/N01 (format note) — not actionable in this package: the HyperfiniteLengthCategories family has no text in the roadmap repository, and signing its citations now is refused by the section check

Change: none.

Evidence: the note itself asks for the sign only "when the family reaches the roadmap repository". HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV are accepted designs on the board, with no content pull request. On a scratch copy I signed the 16 *Needs:* and Dependencies lines that cite them. `gate --sections` then gave `sections: 40 finding(s)`, every one `UNRESOLVED: … HyperfiniteLengthCategories §2.5: no roadmap has that name` and the like. The bare form in the package gives 0 findings, and `supplier_edges` keeps all three edges. When the family reaches the repository, the signs go back in.

## RT-GlobalAndLocalRegistersPartIII~1a/N02, RT-GlobalAndLocalRegistersPartIII~1b/N01 (format note) — applied

Change: the `Suggested.lean` docstring "None of the five headline theorems is statable at the pins" → "None of the headline theorems is statable at the pins … They are listed below in five items: the four headings of the README's Summary, with its first heading, entropy, split into the bounds and subadditivity".

Evidence: the Summary has four bullets: Entropy, Shifts, Deleting an input, Substitution. The docstring has five items, with entropy (2.7(b)) and subadditivity (2.8(d), (e)) apart. The docstring now gives both counts and how they match.

## RT-GlobalAndLocalRegistersPartIII~1a/N03 (format note) — applied

Change: "a private lemma" → "a private theorem" in the Locators of 2.5 (span) and 4.15 (give), and "private lemmas" → "private theorems" in the Locators of 2.8 (local_pair, local_many).

Evidence: in the worker's cache at commit 25d68c0, each of these is declared `private theorem`. Lines of the extractions: OAI26lib FP/Fare.lean line 15 (span), FP/Tempo.lean line 26 (give), FP/Marginal.lean lines 48 and 66 (local_pair, local_many). "Private theorem" is the library's own word, more exact than the review's "private declaration".

## Pattern search

- Checks that use a section their *Needs:* line omits: a script compared the ids cited in each section's Checks with its *Needs:* line, for all sixteen sections. Besides the two of ~1a/C01, it found the following.
  - The first Check of 3.13 ("of entropy 0 (2.7, Checks)") uses 2.7. Repaired the same way: "§2.7 (for the first Check only)" on the *Needs:* line, and "2.7 (for its first Check only)" in the Layer 3 Dependencies. 2.7 needs nothing from Layer 3.
  - A Check of 4.14 ("Gross values carry the starts") and a Check of 3.11 ("Shifts leave rates") cite 4.15(b). 4.15 needs both 3.11 and 4.14, so listing it would make a cycle. These stay as forward pointers in the Check text, outside the *Needs:* paragraph, where the brief puts forward pointers. The 3.11 Check's claim (the rate is unchanged, as the stage is) does not use 4.15. The 4.14 Check uses 4.15(b) only to show that gross values move under shifts.
- "private lemma": no other occurrence; the one remaining "lemmas" (Scope, "the price lemmas at a sound wallet") describes a supplier's statements, not library declarations.
- Homonyms of "Words with other meanings": the other roadmaps named there were not touched. The reviews (~1b, Verified sound) found each homonym where it is named.
- Locators of later Parts: the Downstream consumers name GlobalAndLocalRegistersPartIV and PartV by the uses of this part's sections, not by their own sections. Those entries are unchanged, since the filed text gives no section there.

## Checks

Elaboration of `Suggested.lean` (run from the content checkout): `lake env lean packages/GlobalAndLocalRegistersPartIII/Suggested.lean` gave no output, exit 0. The file declares nothing, so the `#check @name` comparison has no declaration to check: the namespace is empty, as before. Only the docstring changed. The import stays `Mathlib.Algebra.Group.Hom.Defs`, with no `set_option` and no `sorry`.

Dependency check (`gate --depcheck … --movable`):

```text
depcheck: 153 roadmaps, 792 edges, 0 problem(s)
```

The totals change from run to run with the same README: a second run of the edited README gave `149 roadmaps, 768 edges`, and the pre-repair README gave `149 … 768` and `150 … 778`. They count the whole order as read from the open heads. Every run reported 0 problems: no UPWARD, CYCLE or moved line. `depgraph.supplier_edges` on this README gives the same eight suppliers on the same lines before and after the repair. `depgraph.sign_problems` returns `[]` before and after.

Section check (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 7c69287); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProducts (#9034 at ecc04ee); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 6aa40bfc4cd5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The worker's README scans (`gates.scan_process_residue`, `scan_tex_residue`, `scan_latex`) give 0 each. No line has an odd number of backticks.

## Supplier citations of the changed sections

The *Needs:* lines of 1.3, 3.13 and 4.15 changed. Each row was opened where the supplier now stands: the open head named in the section check, or the accepted design on the board for the HyperfiniteLengthCategories family.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes, open head 7c69287, "1.3 Price readers and frames" | yes | requested tickets, price readers, good worlds |
| 1.3 | GlobalAndLocalRegisters §2.5 | yes, open head, "2.5 Inputs" | yes | inputs, 0 ≤ Γ ≤ M |
| 1.3 | GlobalAndLocalRegisters §2.6 | yes, open head, "2.6 Good worlds and evaluation" | yes | needed tickets, Done |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head a3ca37f, "1.3 Laws on tables" | yes | Local(p, c, err) |
| 1.3 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head, "1.7 The inventory contract" | yes | menus, Prices, the ticket menu(m), Holds |
| 1.3 | SimultaneousFeasibilityOfPrices §1.2 | yes, open head, "1.2 Tokens and forks" | yes | (c): the token catalog has the tokens as keys and the auxiliaries of C; added for the second Check |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board, "2.5 Transfer and the quotation" | yes | transfer |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design, "1.1 Laws of orders of magnitude" | yes | ≼, ≺ and their laws |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design, "1.2 The horizon and the scales" | yes | moderate elements, (S1) |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448, "1.1 Consequences of the flow laws" | yes | sums of tests ≤ a test |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design, "4.12 Residue sums and averages at a scale" | yes | (b) monotonicity of residue sums |
| 4.15 | GlobalAndLocalRegisters §1.2 | yes, open head, "1.2 Admitted reads, qualified tests, narrow codes" | yes | (a) qualified tests closed under shifts |
| 4.15 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head | yes | LocalCore stitch law |
| 4.15 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head, "1.21 Stitching of tests" | yes | passage to smaller tests |
| 4.15 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head, "2.10 Tapes, scenes, clamps and data processing" | yes | steps, scenes, (f) clamps of taps |
| 4.15 | ActivationOfProjectedProducts §2.3 | yes, open head ecc04ee, "2.3 Mixing convexity of a kit; the stitch inequality" | yes | (d) stitching, passage to smaller tests |
| 4.15 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd, "1.6 Reads, tests and recoverability" | yes | tests, shifts, ≤ |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | T ≤ T shifted by d for d ≥ 0 |
| 4.15 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design, "2.6 The residue field and the residue map" | yes | res(−d) = −res(d), res of tiny is 0 |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3, second Check, with SimultaneousFeasibilityOfPrices §1.2(c) | a context of one slot aux(a); a context of one slot key(t) with t good | aux(a) ≠ key(t′) for every token t′, since the keys and the auxiliaries are disjoint kinds of slot (SimultaneousFeasibilityOfPrices §1.1(e)): no menu covers it, so there is no window and the slot is not awake; key(t) is covered by the menu {t} of 1 ≤ M good tokens | Check holds; the citation supplies the "keys or auxiliaries" step | Needs line |
| 3.13, first Check, with 2.7 | I empty | the stage is empty, Ω has one point, every read is constant; ex(1, f) ≤ every test, so h = 0 (2.7, Checks); rate 0 (1.4, Checks); flatness reads 0 ≤ 0 | holds | Needs line |
| 4.15, first Check, with 2.7(b) | ready x with starts 0, u = ex(0, id), t = ex(1, id), d = 1 | 2.7(b) for injective code: fare = res(max(a, 0))·rate_ω(x), 0 at a = 0 and rate_ω(x) at a = 1; gross_ω(0) = fare of step(c, v, 0) = 0 (2.5(b)); (d) reads rate_ω(x) ≤ 0 + res(1)·rate_ω(x), an equality | holds | Needs line |
| Scope: the delivery class at GlobalAndLocalRegisters §5.15(d) | the clause at head 7c69287 | (d) defines a delivery as a yield for every input with a chute for every zoom; (a)–(c) define yields, zooms and chutes | the class is (d) | locator |
| Scope: Part II §§14, 16; Part IV §10(b)–(c); Part V §16(d) | the filed Scope paragraph; GlobalAndLocalRegisters Scope at its head | the filed text has the same four locators; GlobalAndLocalRegisters writes "the family's §… of that Part" for the same three Parts | carried as filed | locators |
| KirbyCalculus homonym | KirbyCalculus Conventions 2; README 3.12(a) | a framed link is a disjoint union of embedded circles with framings in a 3-manifold; a link here is an internal additive map A_x → A_y | distinct objects | clause |
| Docstring count | Summary bullets; docstring items | 4 bullets (Entropy, Shifts, Deleting an input, Substitution); 5 items (2.7(b); 2.8(d)–(e); 4.15(b), (d); 4.16(a); 4.16(d)–(e)); 4 + 1 split = 5 | consistent | docstring |
| private theorem | Fare.lean, Tempo.lean, Marginal.lean at 25d68c0 | span, give, local_pair, local_many each declared `private theorem` | exact | wording |

## Beyond the filed text

- *Needs:* citations for Checks: SimultaneousFeasibilityOfPrices §1.2 on 1.3 and §2.7 on 3.13 and 4.15, with their Dependencies sentences. No statement changes.
- The homonym clause now names the framed links of KirbyCalculus.
- The docstring sentence that relates the five Lean-docstring items to the four Summary headings.

## Maintainer notes

- No declaration name, section id or statement changed, so no other roadmap's citation of this part is affected.
- When HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV gain content pull requests, the bare citations on the *Needs:* lines and in the Dependencies paragraphs should take the section sign (~1a/N01).
- `additions.json` stays `{"additions": []}`, and `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged. No source was fetched, and no `needs-references.toml` was written.
- Ownership against open pull requests: no construction was added. The only new cross-roadmap mention, KirbyCalculus, is a homonym note, read at its open head.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope (locators of the later Parts and of the delivery class) | Scope and ownership, first and last bullets of "It leaves to named roadmaps" | reworded: the filed locators Part I §15(d) (= GlobalAndLocalRegisters §5.15(d)), Part II §§14, 16, Part IV §10(b)–(c) and Part V §16(d) are now carried |
| §3 | 1.3 | same: only the *Needs:* line gains a citation for a Check |
| §13 | 3.13 | same: only the *Needs:* line gains a citation for a Check |
| §15 | 4.15 | same: only the *Needs:* line gains a citation for a Check |
