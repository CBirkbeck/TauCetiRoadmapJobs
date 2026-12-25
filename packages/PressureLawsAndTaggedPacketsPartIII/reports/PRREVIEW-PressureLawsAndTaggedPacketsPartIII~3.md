# Review of PressureLawsAndTaggedPacketsPartIII (pull request #8415 at 2c122f3)
**Verdict:** accepted

**Summary.** Accepted: no finding. The four small corrections of the previous review are repaired and each repair was checked against the supplier or the library file it speaks of; the title and the description agree with this head. One format note remains from the previous review (a line of the module docstring of `Suggested.lean` that begins with the word `theorem`), not blocking. One point is left for a human, as before: the licence reading of the prism structure in `Suggested.lean`, which follows the library's field by field.

## N01 — A line of the module docstring of `Suggested.lean` begins with the word `theorem`

Line 38, "theorem there, and `W(A) ⊗ O_K` needs …", is still read by line-based tools as a declaration named `there,`. Rewrapping the sentence so that the line begins with another word avoids it.

## Previous findings

The previous report had no finding; its small corrections and its format note are accounted for here.

- C01 — repaired: line 3 "whose world rules and tag rule (WAPI) it proves"; line 13 "the interface proved here"; a Boundaries item says the base roadmap groups the parts under other names and that §2.1 alone is proved here.
- C02 — repaired: the description now reads "It proves the world rules and the tag rule (WAPI) that PressureLawsAndTaggedPackets states, and states and proves the existence of arenas at a finite place, PrismAPI and Local".
- C03 — repaired: the Locators of 3.6 read "PL/Split.lean (exists_split_galois, pad_exists_split, exists_frob_trivial) for (b)".
- C04 — repaired: the Check reads "for V = ∅ every real c is admitted, and Deep_k(c, ·) holds because the projection e^W_(F,∅) is 0 and Deep_k(c, 0) holds for every c".
- N01 — not repaired: line 38 of `Suggested.lean` still begins "theorem there, and"; written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.5 Check of rule (iii) | V nonempty with h + q₁d ≤ 0; V = ∅ | nonempty: c ≤ value at a point ≤ 0, bound exp(−p^j c) ≥ 1 ≥ norm of ghost_j(y); ∅: condition on c vacuous, projection onto ∅ is 0, Deep_k(c, 0) holds | agrees with PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | none |
| 3.6(b), second clause, locator | exists_frob_trivial in Place/Split.lean (OAI26lib, Split.lean line 77) | hypotheses: number field, Galois over ℚ, n; conclusion: prime p > n and v with frobeniusAt v = 1; README: K Galois, p > n, Frob_v = 1 | agree | none |
| Summary and Boundaries, parts of the family | base roadmap's Downstream consumers and Scope against this text | base: Part II world rules, tag rule (2.1), laws (2.5), harvest, rebates, coupons; Part III engines (2.10), coarse input (2.11), packet estimates (2.12); here only §2.1 proved | new Boundaries sentence true; §§2.10–2.12 exist under those titles | none |
| RelativeFarguesFontaine §3.10, added sentence | K = ℚ; K = ℚ(i) at p = 2 | ℚ: e = 1, one kernel (ξ_j), degree 1; ℚ(i): p = unit·T², ξ_j ⊗ 1 of degree 2 = e, two kernels (T − c), product (ξ_j ⊗ 1) | holds; RelativeFarguesFontainePartII §§2.13 and 3.1 are on main and state fibres of size [E′:E] and factorisation into d degree-one factors | none |

The rows of the untouched statements stand as in the previous review, of `16cd648`.

Supplier citations of the `*Needs:*` lines of the two sections the change touches (the lines themselves are unchanged):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes, open head | yes | lifted projections and Deep (1.4), Hit over every cell V ⊆ U (1.5), rules (i)–(ix) (2.1) |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, main | yes | places above a prime and embeddings into p-adic fields |

- Changed passages: 5 (Summary line 3, line 13, the Check of 2.5, the Locators of 3.6, one Boundaries item), each read against what it cites; the change adds no section, target, source or statement.
- Source locator checked: 1 (exists_frob_trivial, read in Place/Split.lean of OAI26lib at commit 25d68c0).
- Cross-roadmap citations resolved: PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1, 2.10, 2.11, 2.12 and its Downstream consumers and Scope at its open head; IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 and RelativeFarguesFontainePartII §§2.13, 3.1 on main.
- Changed outside the folder since `16cd648`: two lines of RelativeFarguesFontaine §3.10, a section this pull request adds (one sentence, inside the new unit, before its route; its `*Needs:*` line is unchanged). The supplier additions otherwise stand as read before: one hunk for the unit in each of the three folders, and the consumer sentence of PerfectoidQuotients.
- Automatic checks: all passed. Dependency check: `depcheck: 124 roadmaps, 562 edges, 0 problem(s)`. Section check: `0 finding(s)`. The supplier-gap check reports no gap.
- Elaboration of `Suggested.lean`: `declaration uses sorry` at `prismAPI` (line 230), nothing else; the file is unchanged since `16cd648`.
- Pull request's text: title, summary block and prose read against the head: adds a new roadmap (848 lines, 17 declarations), names the three supplier additions with their sections, the four open suppliers and the consumers as the README's Downstream consumers give them; no sentence contradicted.
- Filed text: one paragraph (the five changed passages; none alters a filed statement, status or citation); departures: none.

Overlap check: read PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV; nothing shared. The change adds no object; ownership stands as in the previous review.

Source independence: changed passages only; 2 passages compared with 1 source (the Check of 2.5 and the Locators of 3.6 against OAI26lib), none shared beyond declaration names; largest share OAI26lib, 142 of 153 locators as counted in the previous review, with one declaration name added since; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the targets are inputs of the packet estimates in OpenAI's preprint on the Riemann hypothesis for elliptic curves over ℚ (2026, §§3.4.10–3.4.17) and its Lean library; 2.11 ties the ghost ring to Fontaine's A_inf and θ (Bhatt–Morrow–Scholze, Lemmas 3.2–3.4, as PerfectoidQuotients cites them). Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of fit for OAI26lib (openai/math, unrefereed, read at 25d68c0), which carries arenas, the world rules, PrismAPI and Local at 2; the maintainers ruled this pull request, with layers at every prime, in scope. Field: number theory. No author matches the pull request's.

## Not verifiable

- OAI26lib WBase.lean and W/Digit.lean could not be read in the previous review, and this re-review did not open them again: no changed passage cites them.

## Source issues

- none

## For the human reviewers

- Licence: `PrismData`, `Prism` and `PrismAPI` of `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIII/Suggested.lean` agree field by field, in names and statements, with `PrismRaw`, `WPrism` and `PrismAPI` of openai/math, lean/OAI/NumberTheory/RankCircuits/Prism.lean; `Unram`, `frobeniusAt`, `diffLog` with Place/Frobenius.lean.
- Not tested: of the source with the largest share, OAI26lib, the files WBase.lean and W/Digit.lean could not be read.
