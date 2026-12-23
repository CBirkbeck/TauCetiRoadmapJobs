# FIX-RT-NoPatchRuleByDiagonalizationPartVII~1

Repair of red-team round 1 (passes a and b) of the package NoPatchRuleByDiagonalizationPartVII. The two passes raise one finding between them, the same one, settled once below. The small corrections and format notes of both passes are applied and listed after it; none is disputed.

## RT-NoPatchRuleByDiagonalizationPartVII~1a/F01, RT-NoPatchRuleByDiagonalizationPartVII~1b/F01 (P2) — applied

The finding is right. The filed Check of §6 has two halves, and the Checks of 6.1 carried only the exhaustive count on one window type. That count cannot test that internal sockets of two different types never balance against each other.

Change in the Checks of 6.1: a new bullet, *Two window types*. It says: on 200 random families of one or two connected windows (one or two vertices each, at most two ports, port sockets over two keys of K; 99 of the families have two windows), each of the 832 balanced multisets with multiplicities at most 2 has one multiplicity on each window. In 386 of them the two windows have different multiplicities. In 6 the port sockets balance only across the two windows. The Examples line of Layer 6 names the new Check.

Evidence, from my own code (a scratch script, exact arithmetic on multiplicities). Definitions are those of 0.3 and 6.1: internal socket ((t, d), (t, d′)), port socket read in K, balance as invariance of the socket multiset under reversal.

- To make sure the script reads the definitions as the README does, I first reran the exhaustive half. It gives 664 connected maps on two labelled vertices, 32,920 cases (ports a set of at most two stubs, port sockets over two keys) and 59,976 balanced multisets, with 0 failures. These are exactly the filed numbers.
- Random half, seed 7: 200 families, 99 with two windows, 832 balanced multisets (the empty one counted for every family), 0 failures. 386 balanced multisets have windows of different multiplicities. 6 contain both windows while the records of neither window are balanced alone.
- Second sample, seed 2026: 200 families, 106 with two windows, 846 balanced multisets, 0 failures, 406 and 4. The result does not depend on the sample. The README quotes the first run.

The reviewers' own runs (812 and 813 balanced multisets, 0 failures) agree on the outcome. The exact counts differ, as they should for independent samples.

## Small corrections and format notes (all applied)

- **~1a/C01** (0.2 Check, direction of renaming). The last sentence "Renaming along e⁻¹ instead would be a map on {u, v}, not on {1, 2}" is replaced. The new text says that the superscript names the bijection W → V: G^e is the renamed map of NoPatchRuleByDiagonalizationPartII §1.3 along e⁻¹ : {u, v} → {1, 2}, and renaming G^e along e in that sense gives back G, which pairs (e(2), 1) = (u, 1) with (e(1), 3) = (v, 3). Checked against Part II §1.3 at its head: there the renamed map along e : V → W has involution d ↦ e(flip(e⁻¹ d)).
- **~1a/C02** ((M5) last clause is Mathlib). At the pin, `Fintype.nodup_map_univ_iff_injective` (`Mathlib/Data/Fintype/Defs.lean`, line 236, in `namespace Fintype`) states `(Multiset.map f univ.val).Nodup ↔ Function.Injective f`. This is exactly the last claim of (M5), ⟦f⟧ being `Multiset.map f Finset.univ.val` by the Conventions. Four places change:
  - (M5) now says that this claim is Mathlib's.
  - The *Needs:* line of 0.1 and the route of (M5) cite it in place of `Multiset.nodup_map_iff_inj_on`, which is no longer used anywhere.
  - "From Mathlib" lists it with its file.
  - Scope and ownership reads "(M1) and the last claim of (M5) being Mathlib's".
- **~1a/C03** (12.3, "no class is used"). The route of 12.3 now says, where it uses 11.1: "of 11.1 only the definition of an exhibit is used, not its existence statements".
- **~1a/N01, ~1b/C02** (docstring of `UnweightedKit`). "(a finite set in every statement below)" is replaced by the sentence of README 1.1: "The type of records carries no finiteness, which the statements that need it assume."
- **~1a/N02** (12.3 uses 9.3). The route of 12.3 cites 9.3 where it uses that descriptors are nonempty. 9.3 is added to the *Needs:* line of 12.3 and to the Layer 12 Dependencies. 9.3 needs only 0.1, 8.1, 8.2 and 9.2, so this makes no cycle; the section check confirms it.
- **~1a/N03, ~1b/C01** (Conventions, "Numbering"). "holds the statement that the later parts of this roadmap cite as §N(x)" becomes "is the clause §N(x) of the numbering of this part by paragraphs and letters". The correspondence with its three examples stays. The sentence no longer claims anything about who cites the roadmap, which agrees with NoPatchRuleByDiagonalizationPartVIII citing decimal ids at its head.
- **~1b/C03** (the boundary sums of NoPatchRuleByDiagonalization §2.1(a)). At the supplier's head, §2.1(a) is the vanishing of Σ_(d∈b) u(d) for a list of distinct stubs. No statement, route or Check here invokes it:
  - The Check of 1.1 gets u(v, 0) = 0 straight from the definition: the three stubs outside the list vanish and the vertex sum does the rest.
  - The Check of 9.2 is about the empty list.
  - 1.2 uses only the terminals of a panel.

  The clause is dropped from the §2.1 contract line ("… panels with b terminals for every b ∈ ℕ (1.1, 1.2, 9.2).") and from the Scope line on NoPatchRuleByDiagonalization. No other line of the README mentions "2.1(a)".
- **~1b/N01** (Scope and ownership). "no input of §4.3 there" becomes "no input of NoPatchRuleByDiagonalization §4.3". A search for any other "§… there" shorthand in the README finds none.
- **~1b/N02** (9.1 needs 1.1). A cut deck's guarantee quantifies over the structural configurations of 1.1. 1.1 is added to the *Needs:* line of 9.1 and to the Layer 9 Dependencies. 1.1 needs only 0.1 and supplier sections, so this makes no cycle.

The reviews' sections "For the human reviewers" (licence of the structure and field names) list no finding, and nothing was changed for them.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.1, new Check "Two window types" | 200 random families, seeds 7 and 2026; one or two windows of one or two vertices, ≤ 2 ports, keys {0, 1} | seed 7: 99 two-window families, 832 balanced, 0 failures, 386 uneven between windows, 6 balanced only across windows; seed 2026: 106, 846, 0, 406, 4 | holds, and the test is not vacuous | Check added |
| 6.1, first Check (control of the script) | all 664 connected maps on two vertices, port sets of ≤ 2 stubs, port sockets over two keys | 664 maps, 32,920 cases, 59,976 balanced, 0 failures (764 involutions of 8 darts minus 10² without a cross pair) | the filed numbers, reproduced | none |
| 0.2 Check, new last sentence | G on {u, v} pairing (u, 1), (v, 3); e(1) = v, e(2) = u | G^e pairs (2, 1) with (1, 3); renamed along e it pairs (e(2), 1) = (u, 1) with (e(1), 3) = (v, 3) = G | true in Part II §1.3's convention (d ↦ e(flip(e⁻¹ d))) | wording |
| (M5), last claim as `Fintype.nodup_map_univ_iff_injective` | f constant on {1, 2}; f the identity of {1, 2} | {x, x} not nodup, f not injective; {1, 2} nodup, f injective | the pinned statement is the claim, with `[Fintype α]`, which V carries | citation |
| 9.1 needs 1.1 | the cap-0 Check and the one-part Check of 9.1 | both read "structural configuration" from 1.1 | need real; no cycle (1.1 needs 0.1 and suppliers) | Needs, Dependencies |
| 12.3 needs 9.3 | K = 0: no descriptor; K ≥ 1: {r} of size 1 | size(d) ≥ 1 from 9.3, so old(p) ≠ 0 for p ≠ 0 | the route's step holds as cited | route, Needs, Dependencies |
| 12.3, "of 11.1 only the definition" | the steps of the route that touch exhibits | 11.2(a) and (b) rest on 10.2 and 10.3; no (OL) or (SR) | "no class is used" holds | clause added |
| contract of NoPatchRuleByDiagonalization §2.1 | the Checks of 1.1 and 9.2, the route of 1.2 | one-vertex flows: three stubs vanish, then u(v, 0) = 0 by the vertex sum; empty list: zero flow | (a) not invoked | clause dropped |

## Suggested.lean

Only the docstring of `UnweightedKit` changed, and no binder or type. The elaborated types of `signatures.md` therefore stand. No new `#check @name` comparison was needed: no declaration's signature or variable context changed, and no Lean name was added or removed, so README and Lean still agree name for name.

Elaboration from the content checkout (`lake env lean` on `packages/NoPatchRuleByDiagonalizationPartVII/Suggested.lean`): no error, and nine `declaration uses 'sorry'` warnings, one for each headline theorem (lines 285, 322, 413, 471, 492, 547, 630, 711, 728).

## Citations of other roadmaps in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 (Check) | NoPatchRuleByDiagonalizationPartII §1.3 | yes (head of its open pull request) | yes | renamed map along a bijection V → W, d ↦ e(flip(e⁻¹ d)) |
| 9.1 | NoPatchRuleByDiagonalization §2.3 | yes (head) | yes | unchanged citation, line gains 1.1 |
| 9.1 | NoPatchRuleByDiagonalization §3.3 | yes (head) | yes | unchanged |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes (head) | yes | unchanged |
| 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes (head) | yes | unchanged, (a) for a finite family |
| Scope, contracts | NoPatchRuleByDiagonalization §2.1 | yes (head) | yes | definitions only, (a) no longer claimed as used |
| Scope | NoPatchRuleByDiagonalization §4.3 | yes (head) | yes | named in full |

## Dependency check

    depcheck: 85 roadmaps, 339 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)
    sections: 0 finding(s) against 751e8dff13e5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## For the maintainer

- No Lean name, section id or layer id changed. NoPatchRuleByDiagonalizationPartVIII cites ids that all still hold their content.
- `additions.json` stays empty, and `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged. No source was fetched, and no text is requested.
- Ownership against open pull requests: the changes add no new object, so no new search was needed. The 9.3 and 1.1 needs are internal.
- No passage in the reviews reads as an instruction; nothing suspicious to quote.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §6 (the zipper), its Check | 6.1, Checks | same; the second half of the filed Check (200 random families of one or two windows) is now carried, with the counts of this round's own run, the filed sample having no recorded seed. The previous report listed it as not carried. |
| Conventions (M5) | 0.1 | reworded; its last clause is now cited: Mathlib `Fintype.nodup_map_univ_iff_injective`, the same statement as filed |
| §9(a) (cut decks) | 9.1 | same statement; the *Needs:* line adds 1.1 |
| §12(c) (assembly of the expanded deck) | 12.3 | same statement; the route names 9.3 and says which part of 11.1 it uses |
| Sources, "Roadmaps cited" (Part I §4) | Exact supplier contracts, NoPatchRuleByDiagonalization §2.1 | same; the contract no longer lists §2.1(a), which nothing here uses |

## Beyond the filed text

- In the new Check of 6.1: the number of two-window families (99), and the two counts that show the test is not vacuous (386 balanced multisets with windows of different multiplicities, 6 balancing only across windows). Also the sentence saying what the Check tests that the one-type count cannot.

## Doubts about the filed text

None.
