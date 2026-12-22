# Repair of the package review of NoPatchRuleByDiagonalizationPartIV (round 2)

One review, REV-PKG-NoPatchRuleByDiagonalizationPartIV: one finding (F01), one small correction (C01), one format note (N01). Its "Questions for the author" and "For the human reviewers" sections list no finding and changed nothing.

## F01 (P2) — applied

The filed Comparison of §7 ("BCBA §3(c) writes the gate equations of a circuit as conditions on at most r + 1 bits each") and its citation were indeed missing. Old: 7.2's Comparison opened with the pairwise form; the Scope's comparison list ran §§3.4, 5.3–5.5, … . New: 7.2's Comparison opens "BooleanCircuitsAndBitArithmetic §3.3 writes the gate equations of a circuit of fan-in at most r as clauses of at most r + 1 literals each, so that every condition involves at most r + 1 bits."; the Scope list reads §§3.3, 3.4, … with "the clauses of the gate equations" and "the gate counts there are over B₂".

Evidence: BooleanCircuitsAndBitArithmetic §3.3 (Clauses), at the head of its open pull request, first bullet: at most 2^r·s clauses, each of at most r + 1 literals, for a circuit of fan-in at most r; its models are exactly Sol(C). Filed BCBA §3(c) is that section (3(a) → §3.1, 3(c) → §3.3, 3(d) → §3.4 under the present numbering).

Pattern: every other filed BCBA citation (1(c), 2(a)–(b), 3(a), 3(d), 4(b), 5(a), 5(c)–(e), 6(a), 7(a)–(b)) is carried at its present number; §3.3 was the only one dropped. Because §3.3 counts clauses for every fan-in r, the old tail "the counts there are over B₂" would have been false of it, so it now says "gate counts" (§3.3 has none; §§3.4, 5.3–5.5, 6.1, 6.3 and 7.1–7.3 count gates over B₂). No `*Needs:*` line, Dependencies paragraph or supplier contract changes: it is a comparison.

## C01 (small correction) — applied

Old (Summary, second paragraph): "every statement holds for every width and every Σ." New: "…, and none depends on the reading, dyadic or modulo an integer m ≥ 2, in which NoPatchRuleByDiagonalization measures values." This is in words, without a section number, because the Summary carries no locators. True of the text: no section, Check or Lean declaration mentions ω_φ, μ_φ or a reading of NoPatchRuleByDiagonalization §1.1. The README's other uses of the word ("circuit reading", "Reading the library", "Reading emitted vectors") are other senses.

## N01 (format note) — applied

Old: "Prove:" followed by "(a) If c is fast at cost k and R on Y costs l …" and "(b) If u … costs len c·l + k", so k was free in (b). New: "Prove, for a presentation c of Y fast at cost k:", with (a) opening "If R on Y costs l …" and (b) unchanged. This matches filed §2(d), where "c is fast at cost k" governs both sentences, and the library: `Codec.Fast.check` in D/DSLLogic.lean takes `h : c.Fast w k` and concludes cost `c.len*l + k` (OAI26lib, DSLLogic.lean extraction line 445).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 7.2 Comparison, clause bound | gate x ∧ y (arity 2); gate of arity 4 over B_4 (w ≤ 4); arity 0; a gate with one constant argument | 4 clauses of 3 = 2 + 1 literals; 16 clauses of 5 = 4 + 1 literals; 1 clause of 1 literal; a constant argument drops out of the clause, which then has ≤ arity literals | ≤ r + 1 literals in every case, as BCBA §3.3 states | sentence added |
| Scope "gate counts over B₂" | §3.3 vs §§3.4, 6.1 | §3.3: 2^r·s clauses for any fan-in r (no gate count); §3.4: T·#I·L((d+1)q) + T·#I − 1 gates over B₂; §6.1: 6n² − 8n + 3 gates over B₂ | true with "gate counts"; would be false of §3.3 with "counts" | wording narrowed |
| Summary reading clause | dyadic reading vs modulo 2 | no README statement or Lean declaration takes a reading as input: slab values Σ_(λ(a)=x) γ(a) ∈ ℤ, costs ∈ ℕ, 8.1 orders natural numbers | statement independent of φ | clause added |
| 2.4(b) with c fast | word presentation of I (fast at #I), u with coordinates of cost 0; {0, 1, 2} by two digits, test ¬(u₀ ∧ u₁) of cost 1, l = 0 | len·0 + #I = #I; 2·0 + 1 = 1, one gate | holds; without fastness k is undefined | hypothesis made common to (a) and (b) |
| 2.4(a) | unchanged meaning (hypothesis moved to the opening) | Check: the word 11 rejected for {0, 1, 2}, cost k + l + 1 | holds | none |

## Checks run

Elaboration (`lake env lean` on `packages/NoPatchRuleByDiagonalizationPartIV/Suggested.lean`, from the content checkout): exit 0, six warnings `declaration uses 'sorry'` at lines 146, 275, 303, 328, 370 and 398, no other message. `Suggested.lean` is unchanged by this round. No Lean name was added, renamed or deleted, so README and Lean agreement is unaffected, and no `#check` comparison was needed.

Dependency check:

```
depcheck: 80 roadmaps, 294 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against e5f54067cd9d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## For the maintainer

- No name that other roadmaps cite changed. No section was added, renumbered or removed. `additions.json`, `sources.toml`, `metadata.toml` and `Suggested.lean` are unchanged.
- The review's question for the author still stands. NoPatchRuleByDiagonalization §1.4, at the head of its open pull request, says the calculus of its formats "(…, sorting)" is planned for Part IV. This README's Scope places sorting on the cube in Part V, as the filed list of parts does ("V Sorting on the cube and the host diagonal"). The base roadmap's sentence is the one that disagrees with the filed plan, and it is for that roadmap's author to settle.
- Ownership against open pull requests: checked only for the one new citation, BooleanCircuitsAndBitArithmetic §3.3, read at its open head.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §7 Comparison (BCBA §3(c), conditions on at most r + 1 bits) | 7.2, Comparison, first sentence | reworded; BCBA §3(c) follows its text to BooleanCircuitsAndBitArithmetic §3.3 |
| Owned elsewhere (BCBA §3(c)) and Known sources (3(c), clauses) | Scope and ownership, BooleanCircuitsAndBitArithmetic comparison list | reworded: 3(c) → §3.3, as a comparison (no Needs) |
| Scope paragraph, last sentence ("Nothing in this part depends on the reading of Part I §1") | Summary, second paragraph | reworded: Part I §1 is NoPatchRuleByDiagonalization §1.1, named in words in the Summary |
| §2(d) | 2.4 | same: "c fast at cost k" again governs both (a) and (b), as filed |

## Beyond the filed text

Nothing added. The only new words beyond the filed sentences are the gloss "clauses of at most r + 1 literals each" (BooleanCircuitsAndBitArithmetic §3.3's own form) and "gate counts" in the Scope list.
