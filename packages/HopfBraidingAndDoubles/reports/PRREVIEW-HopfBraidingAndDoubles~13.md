# Review of HopfBraidingAndDoubles (pull request #5469 at cb39054)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 57 lines changed since `f3ee3d6`. The new seven-row table of nonabelian simple groups with at most nine conjugacy classes is correct (class numbers and orders recomputed), and the sentences narrating unread sources are gone. The one finding of the previous review remains in part: the classification L₉ is still a target whose nonsimple entries, their number and their centralizers are stated nowhere and located in no source, as the description itself says. There is one small correction (two further misprinted counts in [CGR] Theorem 2, one of them for a group of the new table), one format note and two questions; three points are left for the human reviewers.

## R01 (P2) — The table L₉ is still a target without its statement: only its seven simple entries are given, and the remaining entries have neither a list, a count nor a locator

The subsection "Complete low-class-number input for the restricted CGR list" still asks to "Construct the finite table L₉ of groups with at most nine conjugacy classes, using the presentations and identifications in [VL85, VL86]" (lines 507–509) and to prove that every finite G with `k(G) ≤ 9` is isomorphic to exactly one entry, with every centralizer identified. The head adds the nonabelian simple entries and says of the rest that "The nonsimple and abelian entries, their presentations, and all centralizer isomorphisms are additional inputs to the complete L₉ theorem" (lines 562–564). So the theorem an implementer is to prove still has no statement: the 33-group list of [CGR] Theorem 2 contains three simple groups (A₅, PSL(2,7), A₆) and thirty nonsimple ones, and for those thirty the exclusion of every other group with `k ≤ 9` rests on a table the README neither gives nor locates. [VL85] and [VL86] carry no theorem, table or page number, and I could not read them (publisher paywall). The simple subtable does not shorten this: of its seven groups only three have `r ≤ 50` (I computed `r` = 22, 32, 44 for A₅, PSL(2,7), A₆ and 58, 74, 74 for PSL(2,11), PSL(2,13), PSL(2,8)), and none of the nonsimple cases is touched.

The smallest change is still one of the two offered before. Either state the rest of L₉ as a theorem a reader can check: the groups for each `k ≤ 9` (at least their number for each k, and for each group a presentation and its centralizers), with the theorem or table numbers and printed pages of the papers that prove each case, read at the source. The abelian part needs no source (an abelian group has `k = |G|`, so these are the 13 abelian groups of order at most 9). Or keep [CGR] Theorem 2 as a cited remark with its corrected counts, keep the simple subtable as a stated partial result, and remove the sentences that make the complete L₉, the 33-group classification and the S-separation targets (lines 484–488, 507–514, 542–552).

## C01 — Two more printed counts in [CGR] Theorem 2 are wrong, one of them for PSL(2,7) of the new table, while the text speaks of "the two corrected counts"

Lines 549–550 ask to prove that the 33 groups satisfy `r ≤ 50` "with the two corrected counts above". Recomputing `r(G) = Σ_[a] k(C_G(a))` for the groups of the printed list gives two further disagreements: the Frobenius group `Z₇ ⋊ Z₃` of order 21 has `5 + 7 + 7 + 3 + 3 = 25` primaries (the source prints 32), and PSL(2,7) has `6 + 5 + 3 + 4 + 7 + 7 = 32` (centralizers of orders 168, 8, 3, 4, 7, 7; the source prints 35). Neither changes membership in the list, so no stated result is affected, but an implementer who filters the table against the printed pairs would be stopped at both. The other printed values I recomputed agree (S₃, A₄, S₄, A₅, S₅, A₆, D₅, D₄, Q₄, D₇, D₈, Q₈, SD₈, the Frobenius groups of orders 18, 20, 36, 42, 55 and 72, the dicyclic group of order 12 and SL(2,3)). The sentence at lines 491–493 would name four corrected counts, and line 550 "the four corrected counts".

## N01 — One new sentence gives an instruction to an implementation

"Its historical computation must be replaced by proved enumeration and elimination in the target implementation" (lines 536–538) speaks of how the work is to be done; "the proof here does not rely on the thesis's machine computation" would say the same as a statement of the plan.

## Questions for the author

- Do [VL85] and [VL86] themselves prove the classification for `k(G) ≤ 9`, or do they treat larger class numbers and tabulate the smaller cases from earlier work (the eight-class thesis now named in the References would be one such)? If the latter, the primary sources of L₉ are the earlier papers, with their locators. I could not read either paper (publisher paywall).
- The References give printed p. 3, Table I on printed p. 50, §3 on printed pp. 10–31 and §4 on printed pp. 32–49 of [Landauer], and the eight-class thesis by its author and title as cited on printed pp. 1 and 53. I could not read the thesis from a source I am allowed to use, so none of these locators was checked; are they read from the pages' own numbers?

## Previous findings

- R01 — partly repaired: lines 516–540 state the seven nonabelian simple entries with [Landauer]; the nonsimple and abelian entries and all centralizers remain "additional inputs" (lines 562–564) with no list, count or locator; R01 above.
- N01 — repaired: "missing", "have not yet been independently read", "unproved source/implementation obligations" and "remain unqualified" are gone; lines 560–565 state what each source supplies. One new sentence of the same kind is N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Simple subtable, class numbers and orders (lines 519–527) | A₅, PSL(2,7), A₆, PSL(2,11), PSL(2,8), PSL(2,13), A₇ by enumeration | (order, k) = (60,5), (168,6), (360,7), (660,8), (504,9), (1092,9), (2520,9); table gives the same | holds | none |
| Exceptional isomorphisms in the table | orders | `|PSL(2,4)| = |PSL(2,5)| = 60`, `|PSL(3,2)| = 168`, `|PSL(2,9)| = 360`; standard isomorphisms | holds | none |
| Counts "zero for k<5, one for k=5..8, three for k=9" (lines 531–533) | the table; `k(PSL(2,q))` | odd q: `(q+5)/2 ≤ 9` gives q = 5, 7, 9, 11, 13; even q: `q+1 ≤ 9` gives 4, 8; A₇ has 9; row counts 1,1,1,1,3 | consistent | none |
| Subtable against the 33-group list | `r` on the simple entries | A₅ 22, PSL(2,7) 32, A₆ 44, PSL(2,11) 58, PSL(2,13) 74, PSL(2,8) 74; [CGR] lists A₅, PSL(2,7), A₆ only | consistent | none |
| [CGR] Theorem 2 printed pairs (lines 484–493, 549–550) | 22 nonabelian groups of the list by enumeration, the three of shape `Z₃²⋊H` by hand | all agree except D₉ 44 (43), Z₂×S₃ 32 (44), `Z₇⋊Z₃` 25 (32), PSL(2,7) 32 (35); all four stay ≤ 50 | list unaffected | C01 |
| Complete L₉ (lines 507–514, 562–565) | README, References | simple part: 7 entries stated; nonsimple part: no list, no count, no locator | statement absent | R01 |

The rows for untouched statements stand as in the previous review, of `f3ee3d6`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Complete low-class-number input for the restricted CGR list | no other roadmap (pinned Tau Ceti `card_irreducibleCharacters` only) | yes, `TauCeti/RepresentationTheory/CharacterTable/Table.lean` | yes | citation unchanged by the diff |

- Source locators checked against the text: 2 in the changed passages ([CGR] reference [35], CGR line 576 and lines 605–626; Theorem 2, CGR lines 593–602). The locators into [Landauer] could not be checked. The seeded sample falls outside the changed passages.
- Library declarations opened at the pin: `TauCeti.card_irreducibleCharacters`, `TauCeti.basisIrreducibleCharacter` (`TauCeti/RepresentationTheory/CharacterTable/Table.lean`).
- Cross-roadmap citations resolved: none in the changed passages; the four of the previous review are untouched.
- Record against the merge base: no layer or item removed, retitled or renumbered; 385 insertions, no deletion; `Suggested.lean` unchanged; nothing changed outside the folder.
- Dependency check: `depcheck: 36 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else; the file is unchanged and its four signatures stand as read before.
- The pull request's title and description agree with this head: they state the seven-row subtable, its source, and that the complete table remains open. The other open pull request touching the folder merges cleanly with it.
- Ownership: no roadmap on `main` and no open pull request whose files I had states a classification of finite groups, or of simple groups, by class number.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, BraidedFusionAndModularData; QuasiHopfAlgebrasAndTwists owns the twisted double `D^ω(G)`; BraidedFusionAndModularData owns the general Verlinde formula and modular action, cited here; the ordinary double of a finite group is owned here; nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source ([CGR]), none shared; [Landauer], [VL85] and [VL86] could not be read, so the new table and its surrounding sentences were not compared with the thesis; the table's seven rows are facts recomputed here; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The new sections compute the modular data of the Drinfeld double of a finite group as in Coste–Gannon–Ruelle (2000), on the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 as read.

## Not verifiable

- [Landauer] (C. A. Landauer, PhD thesis, California Institute of Technology, 1973): the README's link is to the institution's thesis repository, a host I may not read from; no other copy was found. The table's mathematics was recomputed instead; the page and section locators were not checked.
- [VL85], [VL86] (A. Vera López and J. Vera López, Israel J. Math. 51 (1985) 305–338 and 56 (1986) 188–221): both DOIs resolve only to the publisher's paywalled pages; the README gives no locator into them (R01).

## Source issues

- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the dihedral group of order 18 has 43 primaries; it should be 44, by its own formula (m²+7)/2 at m = 9; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says Z₂×S₃ has 44 primaries; it should be 32, by the product rule 4·8 and its formula 2n²+14 at n = 3; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the Frobenius group of order 21 has 32 primaries; it should be 25, the sum 5+7+7+3+3 of its formula (2.25); affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says PSL(2,7) has 35 primaries; it should be 32, the sum 6+5+3+4+7+7 of its formula (2.25); affects nothing.

## For the human reviewers

- Scope: README lines 504–565 make the classification of finite groups with at most nine conjugacy classes, with every centralizer identified, a target of a roadmap on Hopf doubles. No roadmap owns it; FiniteGroupInvariants on `main` treats finite-group invariants.
- Licence: [CGR] is cited as arXiv hep-th/0001158v2 only; it is published as Nucl. Phys. B 581 (2000) 679–717. Its Theorem 2 has a sketched proof resting on the tables of [VL85], [VL86], which are paywalled and were not read.
- Licence: [Landauer] (README lines 691–704) is an unpublished 1973 PhD thesis linked on its institution's thesis repository, a host whose status I could not classify; the README's table restates seven rows of its Table I.
- Not tested: the wording of lines 516–540 was not compared with [Landauer], which could not be read.
