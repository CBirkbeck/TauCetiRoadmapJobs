# FIX-RT-PressureLawsAndTaggedPacketsPartV~1: repair of red-team round 1

Two reviews, three findings. Review a's F01 and review b's F02 are the same finding: the seven claims of the filed §§6–7 and the filed outline of console supply. They are settled once below. Review b's F01 (sign the citations of PressureLawsAndTaggedPacketsPartIII) is settled in its own section. Both are applied. I applied all the small corrections and notes; none is disputed (see "Small corrections and notes").

## RT-PressureLawsAndTaggedPacketsPartV~1a/F01, RT-PressureLawsAndTaggedPacketsPartV~1b/F02 (P2) — applied

Old: left to PressureLawsAndTaggedPacketsPartX. New, with the filed statuses:
- 3.6(a)(v)–(vii): still functions form a K-subalgebra; frozen ⟺ still; the trivial-hue criterion;
- the upgrade in 3.6(c);
- barrier slopes in 3.7(a);
- the split and ground moves in 3.7(b);
- the filed four-step outline under 3.7(e).

"It leaves" keeps only the proofs.

Why applied:
- The filed text is the specification. It puts these claims in this roadmap (§6(a), §6(c), §7(a), §7(b), §7(e)) with status T2. The filed text of PressureLawsAndTaggedPacketsPartX cites them here as "Part V §6(a)", "§6(c)" and "§7(e)" (its own triage records this).
- The routes need no later roadmap on a `*Needs:*` line:
  - finite interpolation and the separation lemma for forward worlds are PressureLawsAndTaggedPacketsPartXI §1.2, clauses (d)(ii) and (d)(iii). Part XI is earlier in the order (line 64 against 566) and is read at its head 820666f;
  - Upgrade is PressureLawsAndTaggedPackets §2.9;
  - the four lemmas of the calculus on one stage are named with the library files that prove them, as the filed T2 status provides: `Stage.Hue.closed`, `Port.Stable.on_iff`, `Rate.untilt` and `matches_split`.
- Each restated claim was checked against the library at commit 25d68c0. The files read are Sharp/Test/Frozen.lean, Station.lean, Slots.lean and Tuner.lean, and Sharp/Realize/Barrier.lean, Moves.lean, Pad.lean, Debit.lean and Console.lean.

Where the statements differ from the filed wording:
- 3.7(a) also states the library's Mark form at every slice at rate r (`Barrier.mark`). The ground move's route needs it at rate 0. The filed Slope form stays as its case r > 0.
- The split move names the codomain Pad(e^g + e^(8g)) of (u, a) ↦ f(a) − u (library `Pad.sub`).

Other places that carried the move, all repaired:
- the opening of Layer 3;
- the status lines of 3.6 and 3.7;
- Scope and ownership (owned items; "It leaves");
- the 3.6 Needs line and the Layer 3 Dependencies;
- the supplier contracts: a new `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI`, and Part I §§2.2–2.5 and 2.9 extended;
- the OAI26lib locator in `sources.toml` (Slots, DeskTheory/Vanish.lean).

Two Checks were added: "Frozen maps grow with the hue" (3.6) and "The fresh desk pays for the split" (3.7).

## RT-PressureLawsAndTaggedPacketsPartV~1b/F01 (P2) — applied

Old → new:
- `PressureLawsAndTaggedPacketsPartIII 4.10` → `PressureLawsAndTaggedPacketsPartIII §4.10` on the Needs line of 4.8.
- `PressureLawsAndTaggedPacketsPartIII 3.7 and PressureLawsAndTaggedPacketsPartIII 4.10` → `PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10` on the Needs line of 4.9.
- The same two forms in the Layer 4 Dependencies.

The citations of PressureLawsAndTaggedPacketsPartIV stay bare, as the review says. That roadmap has no pull request (`roadmaps list`).

The earlier reason has lapsed:
- PressureLawsAndTaggedPacketsPartIII is now an open roadmap pull request, head 16cd648. It has `### 3.7 Witt prisms`, with PrismAPI and its clauses "fine" and "local fractions", and `### 4.10 Layer structures and Local`, with strictness and Local with r ≥ 1. Both agree with 4.8(a) and 4.9(b).
- The section check now reads Part III at that head and gives 0 findings (below).

## Small corrections and notes

All applied. None is disputed.
- **a C01** (consumer line). At the head of PressureLawsAndTaggedPacketsPartXII (496b84b), that roadmap does name this one: around its lines 1469–1470 it says the gate step is "stated in PressureLawsAndTaggedPacketsPartV and proved in PressureLawsAndTaggedPacketsPartX". It takes Engines(P, C) as a hypothesis, not SeedGate as the review read. The line now says exactly that: "takes Engines(P, C) (PressureLawsAndTaggedPackets §2.10) as a hypothesis and names the gate step of 4.9 as its source".
- **a C02, b N02** (two additions take the id 1.4 in EntropyAndSourceCoding). No edit. The unit keeps id 1.4, the id that main gives. See the maintainer notes.
- **a N01, b N01** (Numbering). "The texts filed for the parts of the family number…" → "The family numbers the sections of this roadmap §1–§9…". The column head "Filed as" → "In the family".
- **b C01** (Comparison of 1.2). "follow the route of the Shannon proof" → "follow the route written for the Shannon form in EntropyAndSourceCoding §1.4". Tao's proof of (16) uses submodularity on (X − Y, Y − Z) and (X, Z) (Tao10 lines 374–379, Section 2, p. 8), not the three steps.
- **b C02** (axes of a game). 2.4 now opens: "Let K be a field and J a set of axes; the stages of the watches below carry tripods data on J, and their lines are the lines on J (2.3(c))."

## Adversarial pass on the new and changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.6(a)(v), 1 lies on every hue | a point (i, r = 1) | s_i(1) ∈ Le(0) (cut_h(d)1 = 1 for d > 0, unit law) and ∈ Ge(1); cut_h(1/2)∘cut_(−h)(−1/2) = e_({q₁<1/2}∩{q₁>1/2}) = e_∅ = 0, so s_i(1) = 0 ∈ η | true | route written |
| 3.6(a)(v), constants | x = c constant | tune(c) = c·1, slices at points 0, so constants are still for every hue: the subalgebra contains K | true | none |
| 3.6(a)(v), degenerate α | α with one point | every map is constant, hence still; the subalgebra is everything | true | none |
| 3.6(a)(vi) | α = {a, b}; still = constants; still = all maps | constants only: (a, b) blind, frozen maps are the constants = still; all maps: no blind pair a ≠ b, every map frozen = still | true both ways | none |
| 3.6(a)(vii) | f constant | frozen always; proj_U(c·1) = c·e_U(1) = 0 on a positive cell (0 ∉ U, unit law), so w vanishes on f | both sides true | none |
| 3.6(a)(vii), coding | f with values in β infinite | f(α) finite, enc injective on it; g : β → A_inf agrees on f(α) with g′ ∘ enc | reduction valid | none |
| 3.6(c) upgrade | prev = id; Step(x, x, id, 0) | last clause of Upgrade with prev = id is "Vanish_z(f) gives Vanish_z(f)", trivially true; Step(x, x, id, 0) gives Upgrade(x, x, id, 0) | consistent | none |
| Check "frozen maps grow with the hue" | η = {0} ⊆ η′ | still({0}) ⊆ still(η′), so blind(η′) ⊆ blind({0}), so frozen({0}) ⊆ frozen(η′) | true; the reverse inclusion is not claimed | added |
| 3.7(a) slopes, sign | ceiling (tilt_l(t), 0) at q₁ = r | t·r + q₂ ≤ 0 ⟺ q₂ ≤ −t·r ⟺ Mark(l, t·r) = cap(tilt_l(0), −t·r); the wrong sign Mark(l, −t·r) would ask q₂ ≤ t·r | true as stated | none |
| 3.7(a) slopes, strip | rate r = 0, r = −2 | V = {abs(q₁) < 1}, {abs(q₁) < 3}; {⟨(t,1),q⟩ > b} ∩ V is horizontally bounded | true at every rate | none |
| 3.7(b) split, cost | g = 1, t = 0, ±1, ±5, 30; g = 1.5, 2 | g = 1, t = 0: price(e^8) = log 5961 = 8.692994, price(e + e^8) = log 5967 = 8.694000, cost 0.000503 ≤ e^(−1) = 0.367879; bound δ(8g+2) + 4e^(−7g) = 0.003648; g = 1.5: cost 1.54·10^(−5), bound 1.10·10^(−4) ≤ 0.2231; g = 2: 3.94·10^(−7), bound 3.33·10^(−6) ≤ 0.1353; every t tried below e^(−g) | true | Check added |
| 3.7(b) split, codomain | f(a) = ±⌊e^g⌋, u = ∓⌊e^(8g)⌋ | abs(f(a) − u) ≤ ⌊e^g⌋ + ⌊e^(8g)⌋ ≤ ⌊e^g + e^(8g)⌋ | true | stated |
| 3.7(b) split, frozen clause | δ = 0 instead of δ > 0 | slopes t and −t: −(−t) < t fails, so the separation of slopes needs the offset δ > 0 | δ > 0 needed, as stated | none |
| 3.7(b) ground | lines on 7 axes; T for fee(−T) ≤ 1/T | 7·6 = 42 lines; fee(−1) = 0.146447 ≤ 1, fee(−10) = 0.002481 ≤ 0.1; costs c/2 + c/4 + … ≤ c; Mark(l, t_l·0) = Mark(l, 0) | true | none |
| 3.7(e) outline, sizes | g = 1 | u: abs ≤ e^8, size 8 ≤ 32; χ − u: size log(e + e^8) = 8.0009 ≤ 32 | true | none |
| 3.7(e) outline, play | N/A cost bookkeeping | Step(x, z, prev, a) then Step(z, y, id, b − a) give Step(x, y, prev, b) by 3.6(c); base ∘ r = pr₁(seat_c(i, 0)) = prev(i) since room_c(i) ⊆ {prev(i)} × ℕ | true | none |
| 2.4 with J fixed | J = {0, …, 6} | 42 lines; with watches on two different J in one game, "every line l" would be undefined | fixed | C02 |
| 1.2 Comparison | Tao10, Section 2 | the proof of (16) uses submodularity on (X − Y, Y − Z) and (X, Z) (Tao10 lines 374–379); EntropyAndSourceCoding §1.4 uses the triangular law, relabelling and subadditivity | sentence corrected | C01 |
| 4.8, 4.9 signed citations | Part III head 16cd648 | 4.10: strictness "x ∈ L_n and x² ∈ L_(2n+1) give x ∈ L_(n+1)", Local with r ≥ 1 (= our r > 0, r ∈ ℕ); 3.7: PrismAPI fine for Galois K with μ < ε, local fractions with abs(v(a)) = 1 | agree | signed |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6 | PressureLawsAndTaggedPackets §2.9 | yes, open head 4300cfd | yes: Upgrade(x, y, prev, c) with the four ledger clauses and "Vanish_z(prev ∘ f) gives Vanish_z(f) whenever Carries(y, id; z, f)" | new |
| 3.6 | PressureLawsAndTaggedPackets §2.2 | yes, 4300cfd | yes: Probing, each desk Sound at x_v (forward worlds, home stations) | unchanged |
| 3.6 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head 820666f | yes: (d) vanishing on a world; (d)(ii) finite interpolation over a field; (d)(iii) separation for forward worlds | new, signed |
| 3.7 | PressureLawsAndTaggedPackets §2.3 | yes, 4300cfd | yes: Grading's desks with e = log#α and ht = 0, and its merge clause | already on the line |
| 3.7 | PressureLawsAndTaggedPackets §1.5 | yes, 4300cfd | yes: Carries transports vanishing on horizontally bounded cells; transitive | already on the line |
| 4.8 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes, open head 16cd648 | yes: layer structures at 2 with strictness; Local with r ≥ 1 | signed now |
| 4.9 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10 | yes, 16cd648 | yes: PrismAPI with fine and local fractions; Local | signed now |

Ownership:
- The restored claims are stated by no roadmap on main. They appear at no open head except the design of PressureLawsAndTaggedPacketsPartX. That design is board pull request #43565 at head 4889006, read with `gh api` (read only). It states the same claims at T1, as its 1.1(d) and 2.7(d)–(g), through the calculus of PressureLawsAndTaggedPacketsPartVI.
- `roadmaps grep` for still functions, the split and ground moves and upgrades found only PressureLawsAndTaggedPacketsPartIX 3.9. That section is about products of live games, a different statement.
- Mathlib and Tau Ceti have no radios, stages or desks.

## Checks

Elaboration, `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartV/Suggested.lean` from the content checkout: exit 0, no messages, 2.6 s. The file is unchanged and declares nothing, so there is no `#check @` signature to compare. The restored claims are not headlines, and they are not statable at the pins (no scenes, desks or stages). The addition's files are unchanged.

Dependency check:

    depcheck: 106 roadmaps, 484 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at 16cd648)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

It passed on the first run. Part III and Part XI are now read at their heads.

`roadmaps resolve`: one lead, as before. `PressureLawsAndTaggedPacketsPartIV §1.1` (Conventions, line 33) is a board design with no pull request; its heading `### 1.1 Consequences of the flow laws` is in its design README.

## Notes for the maintainer

- **PressureLawsAndTaggedPacketsPartX's design.** Its 1.1(d) (still functions, frozen ⟺ still, the trivial hue) and 2.7(d)–(g) (upgrade, barrier slopes, the split and ground moves, console supply) now restate claims this roadmap states (3.6(a)(v)–(vii), 3.6(c), 3.7(a), 3.7(b), 3.7(e)). Part X is later in the order. Its next round should cite these sections and keep its T1 proofs as proofs of them, as it already does for ConsoleSupply. Its own coding lemma 1.1(d)(iii) and splitting lemma 1.1(d)(iv) appear here only inside routes. Scope and ownership here leaves Part X "the proofs through the calculus on one stage of the claims of 3.6 and 3.7 whose routes are outlines here".
- **The T2 routes and PressureLawsAndTaggedPacketsPartVI.** Four steps of the outlines are lemmas of the calculus on one stage, named only by library file:
  - the product law on a hue;
  - ports stable under cell projections;
  - ceilings at a rate give marks;
  - the separation of slopes.

  Part X's design locates them in PressureLawsAndTaggedPacketsPartVI 1.5(e), 1.3(d), 1.3(e) and 1.4(d). Part VI is later in the order and cites 2.3(f) here, so a `*Needs:*` edge to it would be upward and would close a cycle. That is why the triage moved the claims. The filed status T2 ("the detailed proof is the collection's at the files named") is what lets them stand here without that edge.

  If the maintainers prefer the triage's move, the previous text is the commit before this round (af66cb5). A re-raise of this finding is then a human's decision.
- **PressureLawsAndTaggedPacketsPartXI** gains a consumer (3.6 uses its §1.2(d)(ii) and (d)(iii)). Its Downstream consumers list names Part X only.
- **Id 1.4 in EntropyAndSourceCoding** (a C02, b N02). The open pull request of EntropyProfilesAndGaussianModels also adds a 1.4 to Layer 1, and `overlaps.md` lists it. The second to merge renumbers its addition and its citations. Here those are README lines 118, 122 (twice now, after b C01), 459, 465 and the contract under `### From TauCetiRoadmap.EntropyAndSourceCoding`, and the Tao10 `version_note`.
- **Names other roadmaps cite.** No section id or name changed. 3.6 and 3.7 keep their ids, and the new claims are clauses inside them.
- **Untrusted text.** I found nothing suspicious in the reviews or in the files read.

## Filed text

| Filed section | In the roadmap | Result |
| --- | --- | --- |
| Scope (the numbering §§1–9) | Conventions, Numbering | reworded (a N01, b N01): "The family numbers the sections of this roadmap §1–§9"; column "In the family" |
| §2 (Classification: the route of (e)) | 1.2, Comparison | reworded (b C01): the route is the one written for the Shannon form in EntropyAndSourceCoding §1.4, as the filed Classification says ("whose route has the three steps of (e)") |
| §4 | 2.4 | same; the axes J of a game fixed in its opening sentence (b C02) |
| §6(a) still functions form a K-subalgebra; frozen ⟺ still; trivial-hue criterion | 3.6(a)(v)–(vii) | reworded: restored as filed, status T2 (was NOT CARRIED); (vii) says "every frame G" explicitly; route outline with PressureLawsAndTaggedPacketsPartXI §1.2 for interpolation and separation, where the filed route gives the library file DeskTheory/Vanish.lean |
| §6(c) under Probing a step is an upgrade | 3.6(c) | reworded: restored, T1 given (a)(vii), as filed ("(b)–(c) T1") |
| §7(a) a barrier gives Slope(l, t, tune(g ∘ f ∘ sym)) | 3.7(a) | reworded: restored, T2; the library's Mark form at every rate stated with it |
| §7(b) split and ground moves | 3.7(b) | reworded: restored with the filed hypotheses, offsets and costs, T2; codomain of (u, a) ↦ f(a) − u named |
| §7(e) Route (T2) of console supply | 3.7, route (e) | reworded: the filed four-step outline written; status T2 |
| §8 | 4.8 | same; Needs line signed (b F01) |
| §9 | 4.9 | same; Needs line signed (b F01) |

## Beyond the filed text

- 3.7(a): the Mark form at every slice at rate r, beside the filed Slope (library `Barrier.mark`).
- 3.7(b): the codomain Pad(e^g + e^(8g)) of the split's second barrier map.
- Two Checks: frozen maps grow with the hue (3.6); the fresh desk pays for the split at g = 1, t = 0 (3.7). The Layer 3 Examples name the second.
- The supplier contract `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI`, for §1.2(d)(ii) and (d)(iii).
- 2.4: the set of axes J of a game.

## Doubts about the filed text

None. The filed claims of §§6–7 check out against the library at 25d68c0: `Radio.still`, `frozen_tune`, `frozen_vanish`, `Step.upgrade`, `Barrier.slope`, `Step.split`, `Step.ground` and `Console.supply`, with the hypotheses stated.
