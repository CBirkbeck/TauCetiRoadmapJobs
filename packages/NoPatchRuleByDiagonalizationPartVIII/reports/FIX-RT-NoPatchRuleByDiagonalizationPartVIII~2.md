# FIX-RT-NoPatchRuleByDiagonalizationPartVIII~2

Repair after red-team round 2 on head 189dded. Two passes, `RT-NoPatchRuleByDiagonalizationPartVIII~2a` and `~2b`, both with the verdict "accepted".

**Findings.** Neither review raises a finding (no R or F item) and neither raises a small correction. Each raises one format note (a/N01, b/N01). Both are true and both are applied. The first is applied with the same repair at two more sections, as the pattern rule asks.

Both reviews list two questions for the human reviewers: the sequencing of NoPatchRuleByDiagonalizationPartVII and the licence of the formal library. Nothing was changed for that section. Neither review re-raises the Part VII sequencing that an earlier repair marked not actionable.

**Files changed.**
- `packages/NoPatchRuleByDiagonalizationPartVIII/README.md`: six Needs lines, the matching six sentences of the Dependencies paragraphs of Layers 2, 6 and 11, and one Conventions bullet.
- Unchanged: `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json`.

## Findings

None raised by either review.

## RT-NoPatchRuleByDiagonalizationPartVIII~2a/N01 (format note) — applied

The note is right: three statements use definitions of Layer 1 that their Needs lines leave out.
- 2.2(v) says "ready at (w, Z, A)", which 1.2 defines.
- The definition in 6.4 says "𝒟 is ready at (w, Z, A)", again 1.2.
- The statement of 2.3 uses "well" (1.1), "ready" (1.2) and "overhead" (1.3).

Changes:
- 2.2: `0.1, 1.1, 1.3, 1.5, 2.1; …` → `0.1, 1.1, 1.2, 1.3, 1.5, 2.1; …`
- 2.3: `2.1, 2.2; NoPatchRuleByDiagonalization §4.1.` → `1.1, 1.2, 1.3, 2.1, 2.2; NoPatchRuleByDiagonalization §4.1.`
- 6.4: `5.3, 6.1, 6.2, 6.3; …` → `1.2, 5.3, 6.1, 6.2, 6.3; …`

The same words were added to the sentences for 2.2, 2.3 and 6.4 in the Dependencies of Layers 2 and 6.

**The same omission elsewhere.** Every numbered section's statement or definition was read against its Needs line, looking for a definition of this roadmap used directly but not listed. Two more were found:
- 11.3 asks for "some separator scheme for (area(r), ρ, K)";
- 11.5 asks for a scheme "for (A, ρ, K)".

In both, ρ = 12a and K are the parameters of 5.1, and neither Needs line had 5.1. Both now list it, in the Needs line and in the matching Dependencies sentence:
- 11.3: `1.5, 2.3, 5.4, …` → `1.5, 2.3, 5.1, 5.4, …`
- 11.5: `10.1, 10.2, 11.2, …` → `5.1, 10.1, 10.2, 11.2, …`

No other section uses an own definition directly without listing it. Objects fixed only by a layer's standing setting are not listed again, because they come in through earlier sections of the layer that do list them:
- the correct catalogs of Layer 9 come in through 9.1 and 9.2, which cite 6.4;
- the buffer in 7.4 comes in through 7.3.

Every added id is an earlier section, so no order changes and no cycle can arise. Each addition also brings the Needs line closer to the filed Needs:
- filed §2 needs §1;
- filed §6 needs §§1, 5;
- filed §11 needs §§1–3, 5–7, 9, 10.

## RT-NoPatchRuleByDiagonalizationPartVIII~2b/N01 (format note) — applied

The note is right. 3.1 cites NoPatchRuleByDiagonalizationPartVII 5.1 and 5.2 on its Needs line, in its route, in "Scope and ownership" and in the contracts. The Conventions bullet "The calculus of records" left out both the sections and the notions.

The bullet now names the notions: "… the aggregate weight of a structural configuration of a deck, transfer along equal multisets, socket counts, cut decks, …". Its list of sections, "…, 4.1–4.3, 7.1, …", becomes "…, 4.1–4.3, 5.1, 5.2, 7.1, …".

The wording follows the contract entry ("§5.1 and §5.2: transfer along equal multisets and socket counts (3.1)"). The filed text of Part VII agrees with it: its §5(a) is the transfer, its §5(b) the socket counts, and its scope names "§5(a)–(b) … transfer along equal multisets, socket counts" among what Part VIII takes.

## Adversarial pass on the changed text

No statement, definition, Check or Lean declaration changed. What changed are prerequisite lists and one list of supplier notions. Each addition was checked as a need:

| changed text | instance read | what the section uses | result |
| --- | --- | --- | --- |
| 2.2 + 1.2 | 2.2(v): "𝒟 is ready at (w, Z, A)" | the seven clauses of readiness (1.2): sizes ≤ A, heats ≤ K, charges ≤ Z, (#records + 2)^K ≤ 2^w, smallness at (K + 1)·2w and 2w, states ≤ 2^((heat+1)w) | needed; 1.2 is earlier than 2.2, no cycle |
| 2.3 + 1.1, 1.2, 1.3 | hypotheses "well at (K, w, Z, A)", "overhead(K, σ, A, Z, #Δ) ≤ 2^w"; conclusion "ready at (w, Z, A)" | 1.1, 1.3 in the hypotheses, 1.2 in the conclusion | needed; all earlier |
| 6.4 + 1.2 | definition of "correct": "𝒟 is ready at (w, Z, A)" | 1.2 | needed; 1.2 is before 6.4 |
| 11.3 + 5.1 | "separator scheme for (area(r), ρ, K)"; route: w = width(r) ≥ 12K | ρ = 12a and K from 5.1 | needed; 5.1 is before 11.3 |
| 11.5 + 5.1 | "separator scheme for (A, ρ, K)" | ρ = 12a and K from 5.1 | needed; 5.1 is before 11.5 |
| Conventions + PartVII 5.1, 5.2 | 3.1(a) route: two placements of one multiset (transfer, Part VII §5(a)); equal numbers of records at the two ends of an edge (socket counts, §5(b)) | the two notions as named in the contracts | true; the list now equals the set of Part VII sections on the Needs lines (27 sections) |

The list of Part VII sections in the Conventions was compared with the Part VII ids on all Needs lines. Both are now the same 27 ids: 1.1, 2.1, 2.2, 2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 7.1, 8.1, 8.2, 9.1–9.3, 11.1–11.4, 12.1–12.3, 13.1 and 13.2.

## Checks

**Elaboration.** `lake env lean packages/NoPatchRuleByDiagonalizationPartVIII/Suggested.lean`, run from the content checkout, exits 0. Its only messages are six `declaration uses 'sorry'` warnings: `reset`, `clip_dyadic`, `clip_expands`, `plan_eventually`, `compression_input` and `compression_every_t`. No error.

`Suggested.lean` is unchanged, so its elaborated signatures are the 90 of this head, compared in the scratch signature list: no declaration lost a binder. No `#check` comparison was re-run, since no declaration changed.

**Dependency check:**

    depcheck: 84 roadmaps, 334 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against 2e5953981a23 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

**Gate failures.** None were listed for this round.

## For the maintainer

- No Lean name, section id or heading changed. Nothing that another roadmap cites moved.
- The Part VII citations stay without the section sign on the Needs lines, as before, so the checks read no edge to that board design. The Conventions bullet is prose, not a Needs line, and keeps its `§§`.
- Ownership against open pull requests: no new object, construction or citation of another roadmap was introduced. The only new names are sections of NoPatchRuleByDiagonalizationPartVII that the roadmap already cites. No new ownership search was needed.

## Filed text

The statements are untouched; only Needs lines and one Conventions list changed.

| filed section | where | status |
| --- | --- | --- |
| §2 (Reset) | 2.2, 2.3 | same (statements unchanged); Needs lines now list 1.2 (2.2) and 1.1–1.3 (2.3), within the filed "Needs: §1" |
| §6 (Alternatives and the catalog of a round) | 6.4 | same (statement unchanged); Needs line now lists 1.2, within the filed "Needs: §§1, 5" |
| §11 (Stages and the compression) | 11.3, 11.5 | same (statements unchanged); Needs lines now list 5.1, within the filed "Needs: §§1–3, 5–7, 9, 10" |

The Conventions bullet carries the filed scope sentence of Part VII on what Part VIII takes ("§5(a)–(b) … transfer along equal multisets, socket counts"). It is no filed section of this roadmap.

## Beyond the filed text

Nothing added in this round.

## Doubts about the filed text

- none
