# FIX-RT-PressureLawsAndTaggedPacketsPartXII~2

Both red-team passes of round 2 raise the same finding, so it is settled once below. That finding is
that 0.9, 0.10 and one sentence of 0.13(c) leave out the pressure laws. Between them the passes also
list two small corrections and two format notes. All four were applied, and none is disputed.
`Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged. The
manifest changed in one locator.

## RT-PressureLawsAndTaggedPacketsPartXII~2a/F01, RT-PressureLawsAndTaggedPacketsPartXII~2b/F01 (P2) — applied differently

0.9 Payout → "Under the pressure laws". 0.10: gain, Slim's income bound, gap → "under the pressure
laws"; Flight, Clip, Stain → "under WAPI and the pressure laws"; cost `≥ 0`, and `h.x ≥ 0` in 0.13(c)
→ "under Grading and harvest". *Needs:* gained PressureLawsAndTaggedPackets §2.5 (0.9) and §§2.3,
2.5 (0.10).

**Verified.** The supplier's Grading (PressureLawsAndTaggedPackets §2.3) contains the flow laws.
Harvest (its §2.6) does not. A read stores its map (its §1.6), so without the laws `ent(id)` and
`ent(signal)` are unrelated. Review 2b's instance is recomputed as a new Check of 0.10. The library
has `[Laws P]` before `Bid.mm`, `total` and `payout` (`Sharp/Protocols/Bid.lean`), before
`gain_nonneg`, `gain_lower`, `step`, `Rig.income`, `Rig.gap` and `Wing.clip`
(`Sharp/Protocols/Flight.lean`), before `stain` (`Sharp/Protocols/Staining.lean`), before
`Fly.nonneg` (`Sharp/Protocols/Flying.lean`) and before `Wing.bounds` (`Sharp/Protocols/Floor.lean`).

**Why "differently".** For the nonnegative cost I wrote Grading, not the full pressure laws. The step
that fails without a hypothesis is `H_x(signal) = e_x`, and that step needs only the flow laws. This is
also how the roadmap states it already: 0.3(d) gives `excess ≥ 0` "under harvest, for `K` Galois" with
Grading standing. The library agrees, since `Tagged.harvest` (`Sharp/Protocols/Batches.lean`) has only
`[Grading P]`, `[Harvest P]` and `[IsGalois ℚ K]`. The pressure laws imply Grading, so every consumer
(0.14, 2.9, 2.10) still has the hypothesis. The other clauses take the pressure laws, as both reviews
ask, because their routes use 0.6(a), 0.8(a) and 0.4(c), which the roadmap states under those laws.

**The same pattern elsewhere.** I compared every lettered clause of Layers 0–3 with the hypothesis
block of the library declaration it cites (`Sharp/Protocols/*.lean`). Two more places had the gap:

- **0.3(d), last sentence.** "Under harvest, `(mμ_b/n_K)·H_x(X) ≤ r` for such a reveal" now reads
  "Under WAPI and harvest, for `K` Galois, … for every reveal `(k, r)` of `X` with
  `Mark(κ, b, m, x, X)`". The route moves the marks to the block, which needs WAPI and `K` Galois.
  `Mark.harvest` (`Sharp/Protocols/Sealed.lean`) has `[WAPI] [IsGalois ℚ K]`. The mark is necessary:
  take a fresh desk on two letters (`ht = 0`) and `X` injective and unmarked. Then `r = 0`, while
  `(mμ_b/n_K)·log 2 > 0`.
- **1.5(d), second sentence.** "For a comfortable plan, under WAPI, …" now reads "under WAPI and the
  pressure laws, …". In the library, `cold_estimate`, `bid` and `settled` (`Sharp/Protocols/Finance.lean`)
  stand under `[Laws P]`. The rig of the trial is defined only under those laws (1.4(b)), and the cold
  estimate uses the cold cap of 0.6(b).

Everything else agrees with the library. Here are the places checked and found right:

| place | what the README has | library |
| --- | --- | --- |
| 0.2(c) | "Holds" from carrying and Dom, under Grading | `Dom.le_ent` needs only `[Laws F]` of the flow (`DeskTheory/Core.lean`), i.e. the flow laws, which Grading contains; this settles the "not verifiable" item of 2a |
| 0.11(a) | no hypothesis | `tag_roll` and `tag_digit` have none |
| 1.5(c) | WAPI only | `Margin.withdraw` has WAPI only |
| 2.7(b) | destruction only | `safe` has destruction only |
| 3.13(b) | masks pass to copies under WAPI | `Mask.copy` has `[WAPI] [IsGalois ℚ K]` |

## Small corrections and format notes (applied)

- **2a/C01.** §0.10 is now on the *Needs:* lines of 1.2 and 1.3 and in their Dependencies sentences.
  The same pattern was in two more places, also repaired. 1.5(c)–(d) use `eu_N` and `hu_N`, and 3.11(a)
  uses `cost_t`, `deficit_t` and flying. Both gained §0.10 on their *Needs:* lines and in their
  Dependencies sentences.
- **2a/N01.** The broken paragraphs are re-wrapped, with no word changed: the *Needs:* lines of 3.14
  and 4.15, and the Dependencies paragraph of Layer 4. The Layer 3 Dependencies paragraph, which my 3.11
  addition broke, is re-wrapped as well.
- **2b/C01.** The Conventions paragraph "The analytic input" now reads "through the floor in the seed
  law (0.14(e)) and through comfort and safety inside the hard step (2.9(a), (b))". This is checked
  against the routes: 0.14(e) takes its bounds from 0.13(c); 2.9(a) asks for comfortable plans (1.2(c));
  2.9(b) uses `Safe` (2.7(b)). The filed text names the same two channels.
- **2b/N01.** The comparison in 2.10 now cites "(its paragraph on that averaging, p. 262, before
  Definition 3.128)". The section 3.6.9 and Definition 3.127 start on printed p. 261 (OAI26RHE lines
  13319–13360). The paragraph "Averaging over band endpoints" is at OAI26RHE line 13376 and
  Definition 3.128 at line 13389. Both stand on printed p. 262, whose running head is at line 13366;
  p. 263 begins at line 13412. The `sources.toml` locator now lists that paragraph on p. 262.

## Checks

**Dependency check** (command of the brief), after all edits:

```
depcheck: 96 roadmaps, 416 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (command of the brief), after all edits:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against 8f41b50e42e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Lean.** I ran `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartXII/Suggested.lean` from
the content checkout. It exited with code 0 and printed two warnings, "declaration uses `sorry`", at
lines 125 and 137. Those are `exists_reach_coarse` and `exists_reach_sharp`. No declaration changed: the
file states only the programme of 0.12, which this round does not touch. The elaborated signatures
supplied with the job show no lost binder, so no `#check` comparison was needed.

## Supplier citations of the changed sections

PressureLawsAndTaggedPackets was read at its open head 4300cfd and RankAndOrderOfVanishing at
12317da. Ids added this round are marked "added".

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5 and 2.6 | yes | yes | the last sentence of (d) uses the tag rule of §2.1 (WAPI, `K` Galois) and harvest's Galois clause (§2.6); Grading (§2.3) is standing |
| 0.9 | PressureLawsAndTaggedPackets §§2.5 and 2.9 | yes | yes | §2.5 added: `Laws(P)` is defined there; `Free` is in §2.9 |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5, 2.6 and 2.9 | yes | yes | §§2.3 and 2.5 added: Grading ("the flow of `P` satisfies the flow laws") and `Laws(P)` |
| 0.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.8 and 2.11 | yes | yes | unchanged; Grading (§2.3) now named in (c) |
| 1.2 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5 and 2.11 | yes | yes | unchanged (§0.10 added, own section) |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8 and 2.10 | yes | yes | unchanged (§0.10 added) |
| 1.5 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5, 2.6, 2.9 and 2.10 | yes | yes | §2.5 already listed covers the pressure laws now named in (d) (§0.10 added) |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | unchanged; only the manuscript locator of the comparison changed |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes | yes | "The prime count with one constant on `[1, ∞)`", `P(σ)` |
| 3.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | unchanged (§0.10 added) |
| 3.14 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.12 | yes | yes | re-wrapped only |
| 4.15 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11 and 2.12 | yes | yes | re-wrapped only |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | re-wrapped only |

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.10(a) cost `≥ 0` | the flow of review 2b over `ℚ`: one letter, liquid `0`, cost `5` for the exact read of the identity at depth `1` and `0` otherwise; wing `((1, 1.5), 3, 4, 1)` | `Scale`: `3 ≤ 4 ≤ 6`; `Fit`: `0.5 ≤ 1`, `1.5 ≤ 2`, `1.5 ≤ 1.7`; `μ_b = 1/3`, `μ_high = 1/12`; harvest: `0 ≤ 0`; `e = 5`, `h = 0`; cost `(1/4)(0 − 3·(1/12)·5) = −0.3125` | false without the flow laws; under Grading the two exact reads bound each other, so `H_x(signal) = e_x` and harvest gives excess `≥ 0` | hypothesis Grading; negative-control Check added to 0.10 |
| 0.10(a), boundary | batch on one letter with `ht = 0` under Grading | `e_x = ent(id) = 0` (`ent ≤ rangeLog = 0`); cost `0` | `0 ≥ 0` holds | none |
| 0.9 payout, losses `≥ 0` | a flow with `cold_k(0) = −2`, which breaks the law `Q(v, s, 0) = 0`; `e₀ = 1`, `H_y(mail) = 0`, `M = 0` | receipt: `−2 + income ≤ cold(exact(1, mail)) = H = 0`, so `income = 2` is allowed; mail loss `0 − 2 = −2` | false without the laws; with them `income ≤ H_y(mail)` and the loss is `≥ M − e₀H ≥ 0` | "Under the pressure laws" |
| 0.10(b) gain | `Y = 0` | `combine(x, X, y, 0) = H_x(X) = e_x`; gain `= eu_N(e_x − e_x) = 0`; `eu_N·H_y(0) = 0 ≤ e_t(x)` | holds, sharp at `Y = 0` | hypothesis named |
| 0.10(c) Slim | `z = y`, `S = Y`, `H = H_y(Y)` | `Dom(y, id; y, id)` by reflexivity, `Vanish_y(0)`; `H = H_y(Y)` | equality; the route through 0.8(a) uses the laws | hypothesis named |
| 0.10(c) Clip, (d) Stain | hypotheses against `Wing.clip`, `stain` | library `[Laws P] [WAPI] [IsGalois ℚ K]`; README now the same | agree | hypotheses named |
| 0.13(c) lot bounds | `m = 3`, the flow above | `h.x = −0.3125` without Grading; with Grading `h.x ≥ 0`; `h.d ≥ −1` is the floor at `ε = 1` (destruction, `K` Galois) | holds under Grading, harvest and destruction | "with Grading and harvest" |
| 0.3(d) last sentence | fresh desk on `{0, 1}` (`e = log 2`, `ht = 0`), `X` injective and unmarked; `X = 0` | unmarked: `r + ht_k ≤ 0`, `ht_k ≥ 0`, `r ≥ 0` give `r = 0 < (mμ_b/n_K) log 2`; `X = 0` (marked): `H_x(0) = 0 ≤ r` | the mark is needed; with it the bound holds | hypotheses and the mark written out |
| 1.5(d) second sentence | hypotheses against `cold_estimate`, `bid`, `settled` | library `[Laws P] [WAPI] [IsGalois ℚ K] [Nonempty N]`; README now the same | agree | "and the pressure laws" |
| Conventions, analytic input | routes of 0.14(e), 2.9(a)–(b), 2.10(b) | 2.10(b) step (2) uses 0.14(e) (bounds by 0.13(c), caps at `m` and `1`) and 2.9(b) (plans of 2.9(a) need comfort 1.2(c); `Safe` 2.7(b) is the floor) | both channels exist; caps remain the only clause used | wording |
| 2.10 comparison locator | printed pages | running head 262 at OAI26RHE line 13366; "Averaging over band endpoints" at line 13376; Definition 3.128 at line 13389; running head 263 at line 13412 | p. 262 | locator |
| *Needs:* additions | §0.10 on 1.2, 1.3, 1.5 and 3.11; PressureLawsAndTaggedPackets §§2.3 and 2.5 on 0.9 and 0.10 | 0.10 needs only Layer 0 sections, so no cycle; section check 0 findings; depcheck 416 edges, 0 problems | consistent | lines and Dependencies |

## For the maintainer

- No section id, Lean name or name cited by another roadmap changed. The statements of 0.9, 0.10 and
  0.13(c) gained hypotheses. Every consumer of them, inside this roadmap (0.11(b), 0.14, 1.4(c),
  1.5(d), 2.6(c), 2.7, 2.9, 2.10, 3.11, 3.13(b)), already assumes the pressure laws. No other roadmap
  cites these sections. The headlines are unchanged.
- The accepted design of PressureLawsAndTaggedPacketsPartXI on the board states the same Layer 0. It
  should take the same hypotheses for its §§9, 10 and 13(c), and for the last sentence of its §3(d). The
  ownership question both reviews leave to the human reviewers is unaffected.
- No source was fetched. The library files read this round were already in the worker's cache under
  the existing key OAI26lib.
- I did not check ownership against open pull requests this round, because no statement or object
  was added.

## Beyond the filed text

- A negative-control Check in 0.10: a flow without the flow laws, where cost `≥ 0` fails.
- The hypotheses written out in 0.3(d), 0.9, 0.10, 0.13(c) and 1.5(d), as above.
- The locator of the averaging paragraph in `sources.toml`.

## Doubts about the filed text

The filed §10 places Definition 3.128 inside "the paragraph after its Definition 3.127". The printed
page shows a different order: Definition 3.127 (p. 261), then a remark, then the paragraph "Averaging
over band endpoints" and Definition 3.128 (p. 262). This is a plain slip of locator, corrected in the
comparison of 2.10.

## Filed text

The filed statements of §§1–16 are unchanged. Layer 0 carries what the filed text cites from Part XI,
and no filed statement of this roadmap lives there.

| Filed section | Where | Status |
| --- | --- | --- |
| §2 Addresses and padded envelopes | 1.2 | same (*Needs:* gained §0.10) |
| §3 Raw sources and tallies | 1.3 | same (*Needs:* gained §0.10) |
| §5 Finance and margins | 1.5 | reworded: the second sentence of (d) repeats "the pressure laws" of the filed first sentence ("Under Laws"), which it relies on (RT-PressureLawsAndTaggedPacketsPartXII~2a/F01 pattern); *Needs:* gained §0.10 |
| §10 The coarse step | 2.10 | same statement; the comparison's locator of the averaging paragraph corrected (a slip: p. 262, before Definition 3.128) |
| §11 The cut | 3.11 | same (*Needs:* gained §0.10) |
| §14 Recoding and the packets | 3.14 | same (*Needs:* re-wrapped) |
| §15 Propagation | 4.15 | same (*Needs:* re-wrapped) |
| Preamble, "The analytic input" | Conventions | reworded: now names both channels the filed text names, the floor (0.13(c), in the seed law) and the hard step (2.9) |
| Owned elsewhere (preamble): the Part XI items stated in Layer 0 | 0.3(d), 0.9, 0.10, 0.13(c) | hypotheses added (RT-PressureLawsAndTaggedPacketsPartXII~2a/F01, ~2b/F01); the filed text cites these items and states none of them |
