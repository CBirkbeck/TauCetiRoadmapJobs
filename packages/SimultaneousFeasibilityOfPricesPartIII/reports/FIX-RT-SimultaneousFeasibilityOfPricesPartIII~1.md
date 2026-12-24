# FIX-RT-SimultaneousFeasibilityOfPricesPartIII~1

Two red-team reviews (pass a and pass b of round 1) were settled. Both reviews give the same finding: the hero flag of the mint clause of 5.14(e) was quantified freely. Each finding, small correction and format note has its own section below. Only `README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-SimultaneousFeasibilityOfPricesPartIII~1a/F01, RT-SimultaneousFeasibilityOfPricesPartIII~1b/F01 (P2) — applied

5.14(e): "for a port t without source, a hero flag h and 0 < n ≤ …" → "for a port t without source whose stamp has hero flag h, and for 0 < n ≤ …". The route of (e) now derives the source, the flag, shelf 0 and the n copies. New negative-control Check: *The flag of a mint is the flag of the port*.

Evidence that the finding is right:
- OAI26lib Inv/Wallet.lean, structure `Mint` (lines 158–162 at commit 25d68c0), has the field `hero : t.stamp.hero = hero`.
- IPC/Deal.lean, lemma `mint`, takes `h : t.stamp.hero = hero` next to `src : t.stamp.source = none` (lines 101–102).
- SimultaneousFeasibilityOfPrices §3.11(c), in its design at the board pull-request head, says: "the port t has no source and the given hero flag".

Counterexample to the old wording: take t sourceless with a non-hero stamp, one give ticket at key t, n = 1 and h = hero. Every hypothesis holds, but the flag field gives false = true, which fails.

Pattern search: 5.14(f) has the only other mints. There the mint is a hypothesis with any flag, as the library's `with_mint` and `then_mint` have it (implicit `hero`). No other clause quantifies a stamp attribute freely.

## RT-SimultaneousFeasibilityOfPricesPartIII~1a/C01 (small correction) — applied

Check *The ink of composed receipts* (5.14): "= w.ink + blanks(l ⊔ m), the ink clause …" → "= w.ink + blanks(l ⊔ m), which is at most w.ink + size(l ⊔ m) (blanks never exceed size), the ink clause …". The move of SimultaneousFeasibilityOfPrices §3.11(c) bounds by size; blanks ≤ size is the library's `blanks_le` (IPC/Receipt.lean).

## RT-SimultaneousFeasibilityOfPricesPartIII~1a/C02 (small correction) — disputed

No edit. The fact the note reports is right. At the open head of PressureLawsAndTaggedPacketsPartV, EntropyAndSourceCoding has §1.4 *Entropy of products of independent labels in groups*; main has §§1.1–1.3 only. But the README already says that PressureLawsAndTaggedPacketsPartV adds that section, and it names it by title, not by an id main lacks.

The requested sentence ("not on main yet, the comparison resting meanwhile on Tao10") is process narrative, which the house style forbids, and it becomes false at that merge. The comparison already rests on a cited source: the Classification of 4.13 states the Shannon inequality for independent X, Y, Z from Tao10, Theorem 1.10, inequality (16). The citation is comparison only; it is on no Needs line.

## RT-SimultaneousFeasibilityOfPricesPartIII~1a/N01, RT-SimultaneousFeasibilityOfPricesPartIII~1b/N01 (format note) — not actionable in this package: the section sign can go back only when the two bases have texts the checks read

No edit. Both notes ask for the sign once ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices have a text in the roadmap repository. Both are board designs now, not in the merge order. Both reviewers tried signed citations on a copy of the README, and the section check refused every one ("no roadmap has that name"). The bare form stays until those designs are content.

## RT-SimultaneousFeasibilityOfPricesPartIII~1a/N02, RT-SimultaneousFeasibilityOfPricesPartIII~1b/C01 (small correction) — applied

Needs lines and Layer 4 and 5 Dependencies sentences:
- 4.11: "§§1.1, 3.8, 3.9 and 3.10" → "§§1.1, 2.6, 3.8, 3.9 and 3.10" (readiness in (c)).
- 4.12: "§§1.1, 2.4, 3.8, …" → "§§1.1, 2.4, 2.5, 2.6, 3.8, …" (spent, mode(v); Model).
- 5.14: "§§1.1, 2.6, 3.8, …" → "§§1.1, 2.4, 2.5, 2.6, 3.8, …" (typed tickets and T(f, ·, x′); spent, places, rebate).

Sections 2.4–2.6 need only §§2.4 and 2.5 and suppliers, so there is no cycle. The section check reports 0 findings.

## RT-SimultaneousFeasibilityOfPricesPartIII~1b/C02 (small correction) — applied

Check *The junk value* (4.11): "only at contexts it asks to be available" → "only at contexts that are available under its hypotheses", with one added clause. Cash asks for the target and reads its ask at the target plus the noise context renamed by supply into supplier slots (SimultaneousFeasibilityOfPrices §§1.6, 3.11). Native ports need nothing (3.9, Checks).

## RT-SimultaneousFeasibilityOfPricesPartIII~1b/C03 (small correction) — disputed

No edit. The premise is false for one of the four roadmaps. SimultaneousFeasibilityOfPricesPartIV has an accepted design on board main (merge-order line 548). That design peels, produces and executes with 5.14 and 5.15, and states the wallet bank as its headline, as the Summary and the Downstream entry say.

For SimultaneousArithmeticRealizationPartII, PartIV and PartV, the filed texts specify the statements named: the translator machine; the triangle at a clean start, its §1(e), which the reviewer checked against 4.13(c); and the expedition of a play with its readiness.

The present tense for a named consumer is the README's timeless form. "is to build" and "is to state" would put the pipeline state into the text, and they become stale when those roadmaps land. The Summary must also name the end-goal chain that the filed text gives.

## Checks run

- **Elaboration.** `lake env lean packages/SimultaneousFeasibilityOfPricesPartIII/Suggested.lean`, run from the content checkout, ended with exit 0 and no output. The file is unchanged. It declares nothing, so the `#check @name` comparison had nothing to compare and found no change.
- **Dependency check** (`gate --depcheck … --order merge-order/ORDER.txt --movable --content …`):
  ```
  depcheck: 122 roadmaps, 553 edges, 0 problem(s)
  ```
  There is no UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections … --content …`):
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
  sections: 0 finding(s) against 3ae0c80488f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Gate failures listed in the brief:** none.

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.14 | SimultaneousFeasibilityOfPrices §3.11(c) | board design head ccc271d, "Stamps, ports, wallets, availability and moves" | yes | Mint(w, w′, t, hero, n): the port has no source and the given flag, shelf_w(t) = 0, shelf_w′(t) ≥ n |
| 4.11 | SimultaneousFeasibilityOfPrices §1.6 | same head, "Rolls, coupons and palettes" | yes | ask(d, ρ, p, x) reads ent at x.ctx ⊔ ρ(noise context) |
| 4.11 | SimultaneousFeasibilityOfPrices §3.11 | same head | yes | supply renames key k to its supplier port, and the native ports are the suppliers; the cash law of §3.12(d) asks the target to be available |

The citations added to the Needs lines are this roadmap's own ids (§§2.4, 2.5, 2.6).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.14(e), mint clause (new) | t sourceless with a non-hero stamp, one give ticket at key t, n = 1: h = hero and h = not hero | h = hero: hypothesis "stamp has flag h" false, so nothing is claimed (old text claimed Mint, whose flag field gives false = true). h = not hero: source none ✓; shelf_S(t) = 0, since the give ticket's slot is absent from T.box ⊇ S.box ✓; shelf_post(t) ≥ stock(give, key t) = 1 ✓ | holds | hypothesis tied to t |
| same | t sourceless with a hero stamp, h = hero, n = 1 (the execution use in SimultaneousFeasibilityOfPricesPartIV) | flag true = true; shelf 0 before, 1 after | holds | none |
| same | n = 0; n = stock + 1 | n = 0 excluded by 0 < n (without a give ticket at key t, shelf_S(t) need not be 0); n = stock + 1 excluded by n ≤ stock | holds | none |
| same | t with a source | excluded by hypothesis; Mint asks source = none | holds | none |
| Check *ink of composed receipts* | l = (an owned key, an auxiliary), m = (an owned key), t sourceless | blanks(l) = 1, size(l) = 2, blanks(m) = 0, size(m) = 1: v.ink ≤ w.ink + 1 ≤ w.ink + 3 = w.ink + size(l ⊔ m) | holds | wording |
| Check *flag of a mint* | the instance of the first row | Mint(w, w′, t, not hero, 1) holds; Mint(w, w′, t, hero, 1) fails on the flag field | holds | new Check |
| Check *junk value*, cash sentence | target one key at a non-native port t; noise context one key k, renamed to the supplier port of k (native); S.box one ticket at t | needs(target, t) = 1 ≤ 1; needs(target ⊔ ρ(noise), t) = 1 ≤ 1; native ports need nothing, so both are available | holds | wording |
| Needs additions 4.11, 4.12, 5.14 | the section check; the Needs lines of 2.4, 2.5 and 2.6 | 2.4: suppliers only; 2.5: §2.4; 2.6: §§2.4, 2.5; section check 0 findings | no cycle | three Needs lines, two Dependencies paragraphs |

## For the maintainer

- **Consumer.** SimultaneousFeasibilityOfPricesPartIV (accepted design on board main) applies 5.14(e) twice, each time at the port's own flag: its 3.8(b) mints at "a sourceless non-hero port", and its execution has "one minted hero copy on the port of A". The corrected clause serves both uses. No section id, heading or name changed.
- **Ownership.** No new object or target was added, so ownership against open work is unchanged.
- **Sources.** No new source was cited, and `sources.toml` is unchanged.
- **Base designs.** SimultaneousFeasibilityOfPrices was read at its board design pull-request head (ccc271d), read-only. SimultaneousFeasibilityOfPricesPartIV was read from board main.
- **Human reviewers.** The "For the human reviewers" sections of both reviews were not acted on. They cover scope, decision 1, the base designs and 4.13(f).

## Beyond the filed text

The new negative-control Check on the flag of a mint (5.14). The cash sentence of the junk-value Check (4.11). §§2.4–2.6 added to the Needs lines of 4.11, 4.12 and 5.14.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §11 | 4.11 | same statement; Needs line adds 2.6; one Check sentence made exact |
| §12 | 4.12 | same statement; Needs line adds 2.5 and 2.6 |
| §14 | 5.14 | reworded: (e) now reads "a port t without source whose stamp has hero flag h", the filed "for a port t without source, hero flag h" with h the flag of t, as the filed Mint of Part I §11(c) defines it; the README's earlier wording had made h free. Needs line adds 2.4 and 2.5; Checks: one label made exact, one negative control added |
