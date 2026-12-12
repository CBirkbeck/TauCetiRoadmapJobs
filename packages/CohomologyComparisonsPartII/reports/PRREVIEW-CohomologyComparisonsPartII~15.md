# Review of CohomologyComparisonsPartII (pull request #5289 at 96926fa)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `3935e45` (0 lines), so the round read the pull request's title and description against this head. The one small correction of the previous review is repaired: the description now states §4.6 with bounded chart dimension when p=2, as the README does, and its account of this folder (one new unit, §4.6, nothing moved or renumbered, no new locator) agrees with the head. There is no finding and no small correction; two format notes carried from the previous review remain, neither blocking. Nothing is left for a human to decide.

## N01 — The *Needs:* line of 4.6 lists §4.4 for steps that 4.4 itself takes from contracts

Line 474 is unchanged: "*Needs:* §3.2; §4.1; §4.2; §4.4; ClassicalAdicEtaleCohomology §4.1." The route uses the K(π,1) step, the ramified descent and the chain behind CN Theorems 4.14 and 4.16, and says it does not use the approximation and rigid étale comparison steps; naming the local-period contracts the route uses, beside §4.4, would tell an implementer what 4.6 waits on.

## N02 — Untouched text: source locators given as lines of a text extraction

Locators such as "EN line 299–308" (for example lines 288, 359, 429) name a place in a file a reader does not have; the source's own theorem, section or printed page is what a reader can resolve. §4.6 itself cites only by section and theorem number. A remark for a separate change.

## Previous findings

The previous review (of `3935e45`) had no finding (no R-numbered point). Its small correction and format notes:

- C01 (description silent on the p=2 hypothesis of §4.6) — repaired: the description now reads "étale locally completions of the charts of its §4.4 (of bounded chart dimension when p=2), on formal nearby cycles and with the constants of §4.4".
- N01 (*Needs:* of 4.6) — not repaired: line 474 unchanged. N01 above.
- N02 (extraction-line locators, untouched text) — not repaired. N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §4.6 as the description states it, against the head (line 467) | p=2 with d=1,2,3; p=3; unbounded d at p=2 | Description: "of bounded chart dimension when p=2 … constants of §4.4". Head: "for p=2 its chart dimension d is bounded"; CN Prop. 3.10 factor 2^(2(d+1)) = 2^4, 2^6, 2^8; a 3-adic unit at p=3 | Agree: hypothesis only at p=2, maximum of c_2 exists exactly when d is bounded |
| §4.6, lattice at the consumer's Check | p=2, r=2; p=3, r=2 | a=⌊r/(p−1)⌋: 2 and 1; p^a·a! = 8 and 3; consumer §5.3 Check quotes (1/8)ℤ_2(2) | Agrees with 4.1 and with the consumer |
| §4.6, the description's "no locator beyond those the README already gives" | CN Theorems 4.14, 4.16; CN §2.2.2 | README on main already cites "CN Theorems 4.14 and 4.16" in 4.4 and CN §2.2.2 in the local-period contracts; CN line 2305 and 2384 carry those theorems with p^(Nr+c_p) | Sentence true at this head |
| Consumer use (ProetaleCohomologyOfPAdicCurvesAndTowers §5.3) | Drinfeld half-plane model, d=1; semistable pieces of fixed dimension | Its route: "c_p depending only on p and, for p = 2, on the dimension of U"; d constant, so bounded; c_2 factor 2^4 at d=1 | Hypothesis of 4.6 satisfied by the consumer |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `3935e45`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 (statement and *Needs:*) | ClassicalAdicEtaleCohomology §4.1 (main) | yes, "4.1 Formal étale sites and specialization" in its Layer 4, on main and at this head | yes: étale sites of type-(S) formal schemes, generic fibre and specialization | supplier at merge-order line 82, this roadmap at 219; the supplier does not cite this roadmap (0 occurrences) |

- Source locators checked against the text: 3, in CN (Proposition 3.10, CN line 1569; Theorem 4.14, CN line 2305; Theorem 4.16, CN line 2384). The seeded sample falls in no changed passage (none changed); of it, 4.6 was read again as the description's subject.
- Library declarations opened: none; `Suggested.lean` has no named declaration (42 lines, a module docstring), so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §4.1 on main; ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 at this head lists CohomologyComparisonsPartII §4.6 in its *Needs:* and in its supplier contracts.
- Record against the base: 23 insertions, 0 deletions in this folder; no layer or unit removed or renumbered; headings added: 4.6 and the supplier subsection for ClassicalAdicEtaleCohomology; no gap token or "must provide" line introduced.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 37 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output; file unchanged, no `set_option`, no sorried data.
- Changes outside the folders the pull request names: none (the diff restricted to everything else is empty). The two open tree-wide revisions conflict with this pull request in other folders only; the doubly added AlgebraicModuliForArithmeticGeometry §7.10.3 concerns another folder (the second to merge renumbers its addition and its citations).
- Pull request text: title count 34 = 32 declarations turned into citations + 2 stated in their consumer; 35 new units = 11+6+3+3+2+1+2+1+1+3+1+1 over the 12 suppliers of its table; 24 README files and three `Suggested.lean` files = the files the head changes against the base. For this folder: one unit, §4.6, for ProetaleCohomologyOfPAdicCurvesAndTowers, as the table and the note say.

Overlap check: read PadicHodgeRegulators, CohomologyComparisons, ProetaleCohomologyOfPAdicCurvesAndTowers (the third list is empty); nothing shared. The bounded formal comparison of 4.6 is owned here and consumed by ProetaleCohomologyOfPAdicCurvesAndTowers §5.3.

Source independence: changed passages only; no passage of the folder changed since `3935e45`, so none was compared again (the previous comparison, 3 passages with CN, none shared, stands); largest share of the README's locators AM, as in the previous count (117 of 461); no layer added, removed or reordered, so contents were not compared.

Research link: §4.6 is the formal-scheme form of the bounded Fontaine–Messing comparison with p-adic nearby cycles of Colmez–Nizioł (2015, Theorem 1.1 and §5.2.3), on the lattice of Ertl–Nizioł (2016, Theorem 2.3); ProetaleCohomologyOfPAdicCurvesAndTowers uses it for Stein spaces. Rests on the README and on CN as read.

## Not verifiable

- Whether the general exponent A(e,2,r) of 4.4 and 4.6 is independent of the chart dimension at p=2: it rests on the printed statement of CN Theorem 1.1(ii), whose proof descends from a bound that depends on d. With d bounded in 4.6 a single A exists in any case.
- BesserII stays uncertified; no changed line uses it.
- The description's account of the other folders of the pull request was checked for its counts only, and the description as quoted is cut in its last note; what follows the cut was not read.

Automatic checks set aside as false positives: no check failed. The citation resolver's lead "HuberKings §2.2" (line 216) is a reference key of this README, not a roadmap citation.

## Source issues

- **Gap** in CN at Theorem 1.1(ii), p. 2: the source says the general exponent N(e,p,r) is independent of X; it should record a dependence on the dimension d at p=2, since the proof (Theorem 5.4(ii), p. 55) descends from the bound of (i), whose c_2 depends on d; affects a stated result.
- **Misprint** in CN at Theorem 5.4(i), p. 54: the source says the constants N and c_p are universal; it should say, as Theorem 1.1(i) does, that c_p depends on p and, for p=2, on d; affects nothing.

## For the human reviewers

- none
