# FIX-RT-PressureLawsAndTaggedPacketsPartXII~1

Both red-team passes accepted the roadmap. Neither raised a finding (no R or F item). Between them
they listed four small corrections and three format notes, two of which are the same note. Each item
gets its own section below, and every item was applied. No statement, hypothesis, constant or Lean
declaration changed. `Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json` are
untouched.

## RT-PressureLawsAndTaggedPacketsPartXII~1a/C01 (small correction) — applied

Every *Needs:* line now cites the supplier section of each interface its statement names: §2.1 WAPI,
§2.5 the pressure laws, §2.6 harvest, §2.8 Gaussian coupons, §2.9 Free and §2.11 calibration. The
Dependencies sentences match. Sections: those the review lists, plus 0.10, 2.7, 3.12 and 3.14 (same
pattern, found by a keyword scan). 3.11 also cites §2.10, the Gates behind its studio.

## RT-PressureLawsAndTaggedPacketsPartXII~1a/C02 (small correction) — applied

0.1, second Check: the ending "so the strict inequality `a_r < b_l` is needed" now reads "so the route
of (c) gives nothing for such a band, and the definition of `Overlap` asks `a_r < b_l`". The Check
shows only that the route fails at `a_r = b_l`. It gives no counterexample to the statement.

## RT-PressureLawsAndTaggedPacketsPartXII~1a/C03 (small correction) — applied

0.12's locator now names `Sharp/LP/Seed.lean`, with `Integral.width`, `Seed.integrate` and
`Seed.precise`. I read that file at commit 25d68c0: `Integral.width` is exactly the width lemma of
0.12(c). `Seed.integrate` and `Seed.precise` are the two consequences that 0.12(c) draws from it. The
`sources.toml` locator now lists `Seed` among the `Sharp/LP/` files.

## RT-PressureLawsAndTaggedPacketsPartXII~1a/N01 (format note) — applied

In the `## Scope and ownership` paragraph "Stated by PressureLawsAndTaggedPackets and cited above",
each bare `(§x.y)` now reads `(its §x.y)`. This covers `§§1.5–1.9` and every section from `§1.10` to
`§5.8`, so no citation can be read as one of this roadmap's own 2.8–2.10 or 1.5.

## RT-PressureLawsAndTaggedPacketsPartXII~1a/N02, RT-PressureLawsAndTaggedPacketsPartXII~1b/N01 (format note) — applied

The abbreviation `PR/` is now `Protocols/` at all 69 library locators. The Conventions line now reads
"with `Protocols/` short for its folder `Sharp/Protocols/`".

## RT-PressureLawsAndTaggedPacketsPartXII~1b/C01 (small correction) — applied

0.11, Check: "(cube of side `5`)" now reads "(the cube `abs(y) ≤ 5`)". `Cube(w)` is
`abs(har_σ) ≤ e^w/2`, so at `e^w = 10` the bound is 5, the half-side.

## Checks

**Dependency check** (command of the brief):

```
depcheck: 96 roadmaps, 414 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The added citations are of PressureLawsAndTaggedPackets, which was
already a supplier, so the edge count is unchanged.

**Section check** (command of the brief):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against 8155b43d99ca (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Elaboration.** `lake env lean packages/PressureLawsAndTaggedPacketsPartXII/Suggested.lean`, run from
the content checkout, exits 0. The only output is the two expected warnings that a declaration uses
`sorry`, for `exists_reach_coarse` and `exists_reach_sharp`. The file has no `TauCeti.*` import.

**Signatures.** I elaborated `#check @name` for all ten declarations in one scratch file. Each type
agrees with README 0.12(a)–(b): `D` is chosen before `t`, `M`, `R`, `X` and `Θ`; the hypotheses are
`0 ≤ X ≤ Ct` and `1 ≤ Θ ≤ Ct` with charge `C(t + g)` (coarse), and `1 ≤ M`, `0 < p ≤ 1`, `0 ≤ X`,
`1 ≤ Θ` and `1 ≤ g` (sharp). No binder is lost, and nothing changed.

**Sign check.** I ran the worker's `depgraph.sign_problems` on the new README against the old one. It
reports 0 problems on the changed lines and 0 on the whole file.

**Needs scan.** A keyword scan matches each interface name in a section's statement against the
supplier ids on its *Needs:* line. Before the repair it flagged the 20 sections repaired above. After
it, it flags only 4.16, for the word "harvest" in comparison prose. 4.16 states no target, so this is
not a hypothesis.

**Package checks.** The worker's `additions.package_problems` and `additions.citation_table_problems`
(this report against the README before and after) both return `[]`.

**Re-wrapping.** I re-wrapped the touched *Needs:* paragraphs of 1.4 and 2.10, and the Dependencies
paragraphs of Layers 0–3. A word-by-word comparison before and after the re-wrap is identical.

## Supplier citations of the changed sections

The `Protocols/` rename touched the locator of almost every section, so this table lists every
*Needs:* citation of another roadmap: one row per section and cited roadmap. PressureLawsAndTaggedPackets
was read at its open head (4300cfd) and RankAndOrderOfVanishing at its open head (12317da). Ids added
this round are marked "added". The other ids are unchanged from the package; I confirmed each heading at
the head and its subject against the use, as both review passes also did.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10 and 2.1 | yes | yes | cut law, ghost components, tags and carrying, `PowerTag`, `Tagged`; the tag rule of WAPI for Galois `K` |
| 0.2 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9, 2.2, 2.3 and 2.9 | yes | yes | flow laws (0.2(e)), Probing, Grading's kernel, block and merge, `Upgrade` |
| 0.3 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5 and 2.6 | yes | yes | batches, WAPI, Grading's image desk, the pressure laws, harvest's clause for a Galois field mapped in |
| 0.4 | PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5 and 2.12 | yes | yes | `ent ≤ rangeLog`, `Cube`, fresh desk, the pressure laws, the tiling of radius `r_F` |
| 0.5 | PressureLawsAndTaggedPackets §§1.8, 2.3 and 2.5 | yes | yes | §2.5 added: "Assume the pressure laws" |
| 0.6 | PressureLawsAndTaggedPackets §§2.3, 2.5 and 2.9 | yes | yes | §2.5 added: "Assume the pressure laws"; `Upgrade` in equip |
| 0.7 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | sensor clause, loss at most `ℓ_b` |
| 0.8 | PressureLawsAndTaggedPackets §§1.7, 2.3, 2.5 and 2.9 | yes | yes | §2.5 added: "Assume the pressure laws"; contexts, merge, `Free` |
| 0.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | `Free` in the second alternative of the bid |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.6 and 2.9 | yes | yes | §2.1 added: WAPI in (b)–(d); `Scale`, `Fit`, `rate`; harvest in (a) |
| 0.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6 and 2.12 | yes | yes | §§2.1, 2.5, 2.6 added: descent "under the pressure laws, WAPI and harvest"; `r_K` |
| 0.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.8 and 2.11 | yes | yes | §2.5 added: pressure laws in (a) and (c); `target_K`, Gaussian coupons, `Caps` |
| 0.14 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.9 and 2.11 | yes | yes | §§2.1, 2.5, 2.6 added: pressure laws, WAPI in (c)–(e), harvest in (d)–(e); `SeedGate`, `Caps` |
| 1.1 | PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8 and 2.10 | yes | yes | design, `Good`, `vol_K`, `feeG`, `span`, `target_K` |
| 1.2 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5 and 2.11 | yes | yes | §2.1 added: WAPI in (d); both clauses of `Caps`, destruction in (c) |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8 and 2.10 | yes | yes | alphabets and `Gaussian(P)`; forecasts of `Good` |
| 1.4 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10 | yes | yes | §§2.1, 2.5 added: pressure laws in (b)–(c), WAPI in (b)–(c); Works |
| 1.5 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5, 2.6, 2.9 and 2.10 | yes | yes | §§2.1, 2.5, 2.9 added: WAPI in (c)–(d), pressure laws in (b) and (d), `Free` in (d); harvest; `#I ≤ DL(g + log L)` |
| 2.6 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | added: the advance is "under WAPI and the pressure laws" |
| 2.7 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10 and 2.11 | yes | yes | §§2.1, 2.5 added: hard and soft steps under WAPI and the pressure laws; fee bounds of `Good`; destruction in (b) |
| 2.8 | PressureLawsAndTaggedPackets §2.11 | yes | yes | `Calibrated` at order `1` |
| 2.9 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | §§2.1, 2.5, 2.6, 2.8 added: the theorem's pressure laws, harvest, Gaussian coupons, WAPI in (b)–(c); `Gates`, `Calibrated` |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | §§2.1, 2.5, 2.6, 2.8 added: hypotheses of (a) and (b); `Gates`, `Coarse`, destruction's two clauses |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes | yes | `P(σ)`, one constant on `[1, ∞)`, used at `σ = 1/2` |
| 3.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | all added: hypotheses of (c), (c′); `Gates` behind the studio; `Calibrated(ι)`, destruction |
| 3.12 | PressureLawsAndTaggedPackets §§2.5 and 2.12 | yes | yes | §2.5 added: (d) is "under the pressure laws"; `discFactor` |
| 3.13 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | added: dye and payload "under WAPI and the pressure laws" |
| 3.14 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.12 | yes | yes | §§2.1, 2.5 added: recode and packets under WAPI and the pressure laws; `Packets` with both clauses |
| 4.15 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11 and 2.12 | yes | yes | §§2.1, 2.5, 2.6, 2.8 added: hypotheses of (b), (b′); `Engines`, destruction, `Packets` |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | `P(1/2)` as a conclusion |
| 4.16 | PressureLawsAndTaggedPackets §2.12 | yes | yes | comparison only |


## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1, second Check | band `(1.4, 1.6)` inside `b = (1, 2)`; `l = (1, 1.5)`, `r = (1.5, 2)` | inside `l` needs `1.6 < 1.5`: false; inside `r` needs `1.4 > 1.5`: false; the pieces `(1.4, 1.5)` and `(1.5, 1.6)` of the cut at `3/2` need `1.5 < 1.5` or `1.5 > 1.5`: false | the route fails at `a_r = b_l` | wording only |
| 0.1(c), contrast | `r = (1.4, 2)`, so `a_r = 1.4 < 1.5 = b_l`; cut at `z = 1.45` | `(1.4, 1.45)` inside `l`: `1 < 1.4` and `1.45 < 1.5`; `(1.45, 1.6)` inside `r`: `1.4 < 1.45` and `1.6 < 2` | the route works when the inequality is strict | none |
| 0.11 Check | `K = ℚ`, `e^w = 10`, `n = 10`, `f = (3, 4)` | cube bound `e^w/2 = 5`, with `3` and `4` inside it; closeness bound `10/(2·9) = 0.556`; errors `abs(3 − 3.4) = 0.4` and `abs(0 − 0.34) = 0.34` | holds | wording only |
| 0.12(c) width lemma against `Integral.width` | general; `n = 2` | the library has `AtWidth H L X K`, `1 ≤ K`, `0 ≤ X`, `2 ≤ n`, `z = 1/n` giving `h.x ≤ X + 100z(X + K)` and `h.d ≤ (X + 100z(X + K))/z²`, as the README states; at `z = 1/2`, `Y = 51X + 50Θ` and `Y/z² = 204X + 200Θ`, which give `≤ 101Ct` and `≤ 404Ct` under `X, Θ ≤ Ct` (`Sharp/LP/Coarse.lean`, `run`) | agrees | locator added |
| `Seed.integrate`, `Seed.precise` | general | `Reach R Y (Y/z²)`; `0 < p` gives `∃ d, Reach R (X + p) d`, the two consequences 0.12(c) draws | agrees | locator added |
| Needs additions | each added id | the heading exists at 4300cfd and defines the named hypothesis (table above); no new roadmap edge; depcheck 414 edges, 0 problems | consistent | Needs and Dependencies |

## For the maintainer

- No name that another roadmap cites changed. No section, Lean name or id changed.
- To read `Sharp/LP/Seed.lean` I fetched it through the sources service, as the GitHub page at commit
  25d68c0, into a scratch manifest that I then deleted. It belongs to the existing key OAI26lib, whose
  locator now lists it. No new key was made, and no `needs-references.toml` was written.
- The questions the two reviews leave to the human reviewers are unaffected by this round and are not
  repeated here. They are the second plan of Layer 0 in the accepted design of
  PressureLawsAndTaggedPacketsPartXI, the reuse of `Sharp/LP.lean` in `Suggested.lean`, and the
  out-of-date consumer sentence in PressureLawsAndTaggedPackets.
- I checked no ownership against open pull requests this round, because no statement was added.

## Beyond the filed text

Nothing beyond the filed text was added this round. The only new material is the supplier sections on
*Needs:* lines (all of PressureLawsAndTaggedPackets, which the filed text names) and the locator of
the width lemma.

## Doubts about the filed text

None new.

## Filed text

The statements of the filed sections are unchanged. Only their *Needs:* lines and Dependencies
sentences gained citations of PressureLawsAndTaggedPackets sections.

| Filed section | Where | Status |
| --- | --- | --- |
| §2 Addresses and padded envelopes | 1.2 | same (*Needs:* gained §2.1) |
| §4 Trials and the slim specialisation | 1.4 | same (*Needs:* gained §§2.1, 2.5) |
| §5 Finance and margins | 1.5 | same (*Needs:* gained §§2.1, 2.5, 2.9) |
| §6 Readiness and one advance | 2.6 | same (*Needs:* gained §§2.1, 2.5) |
| §7 Tuning; the hard and the soft step | 2.7 | same (*Needs:* gained §§2.1, 2.5) |
| §9 Kites: the two steps | 2.9 | same (*Needs:* gained §§2.1, 2.5, 2.6, 2.8) |
| §10 The coarse step | 2.10 | same (*Needs:* gained §§2.1, 2.5, 2.6, 2.8) |
| §11 The cut | 3.11 | same (*Needs:* gained §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11) |
| §12 Load and masks | 3.12 | same (*Needs:* gained §2.5) |
| §13 Dyeing and the payload | 3.13 | same (*Needs:* gained §§2.1, 2.5) |
| §14 Recoding and the packets | 3.14 | same (*Needs:* gained §§2.1, 2.5) |
| §15 Propagation | 4.15 | same (*Needs:* gained §§2.1, 2.5, 2.6, 2.8) |
| Owned elsewhere (preamble): the Part XI items stated in Layer 0 | 0.1, 0.5, 0.6, 0.8, 0.10, 0.11, 0.12, 0.13, 0.14 | same: *Needs:* lines, two Check wordings (0.1, 0.11) and one locator (0.12) |
| Notation and conventions (preamble) | Conventions, "Sources" | same: the abbreviation `PR` is now `Protocols/` |
