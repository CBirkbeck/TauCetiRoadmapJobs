<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43939#issuecomment-8000664445 -->
Red team round 2 pass a (claude) of a8df87f

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources, none shared beyond lists of hypotheses (longest run 8 words, in the restatement of Lemma 3.130 in the comparison of 2.10); largest share OAI26lib, cited in 29 of the 30 sections against 13 printed locators of OAI26RHE in 2 sections; contents compared with the file list of OAI26lib's `Sharp/Protocols` and with OAI26RHE 3.6.9–3.6.17: independent (each section gathers one to nine files, in an order the `*Needs:*` chain 1.1 → 1.5 → 2.6 → 2.7 → 2.9 → 2.10 → 3.11 → 3.12 → 3.13 → 3.14 → 4.15 forces; the manuscript's induction on the order and its oscillators have no section).

**Research link:** the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as read here. No refereed publication states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries the coarse step, the cut and the propagation theorem (read at commit 25d68c0); the field, number theory, passes on its own.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Sections 0.9 and 0.10, and one sentence of 0.13(c), state their results for every setup, but their routes and the library prove them only under the pressure laws

   An implementer who takes these statements as written is asked to prove, for a bare setup `P`, facts
   that have no proof there and that nothing in the roadmap supplies. In
   PressureLawsAndTaggedPackets the flow laws are not part of a setup: they enter only through Grading
   (its §2.3, "Grading(P) holds when the flow of P satisfies the flow laws"), which is a conjunct of the
   pressure laws (its §2.5). The README respects this elsewhere: 0.2 and 0.3 open with "Assume
   Grading", 0.5, 0.6, 0.8 and 0.14 with "Assume the pressure laws", and 0.4, 0.7, 0.11(b) and 0.13(a)
   say "under the pressure laws" clause by clause. Three places do not:

   - **0.9** (line 441 on) states the payout with no hypothesis. Its route takes "the balance of
     0.8(c)" and `income ≤ H_y(mail)`, and 0.8 proves these under "Assume the pressure laws". The
     library has `variable [Laws P]` before `mm`, `total`, `recovery`, `payout` and `payout_settled`
     (OAI26lib, `Sharp/Protocols/Bid.lean`).
   - **0.10** has no standing hypothesis; (b), (c) and (d) say at most "under WAPI, for `K` Galois" and
     (a) "under harvest, for `K` Galois". But `gain(x, g) ≥ 0` and `eu_N·H_y(Y) ≤ e_t(x) + gain` rest on
     `combine ≥ H_x(X)`, `H_y(Y)` of 0.8(a); the flight on the payout of 0.9 and the joined marks of
     0.3(d) ("under WAPI and the pressure laws"); `H ≤ H_y(Y)` and the gap inequality of (c) on the Ruzsa
     inequality of 0.8(a) and the cube cap of 0.4(c); the clip on the full batch of 0.4(d); the stain of
     (d) on a reveal on a merge and 0.6(b); and "flying batches have cost `≥ 0`" of (a) on 0.3(d), which
     needs `H_x(signal) = e_x` for an injective signal, a consequence of the flow laws. The library
     agrees: `variable [Laws P]` stands before `gain_nonneg`, `gain_lower`, `step`, `income`, `gap` and
     `Wing.clip` (`Sharp/Protocols/Flight.lean`), `stain` has `[Laws P] [IsGalois ℚ K] [Spectrum.WAPI]`
     (`Sharp/Protocols/Staining.lean`), and `Fly.nonneg` has `[Laws P] [IsGalois ℚ K] [Harvest P]`
     (`Sharp/Protocols/Flying.lean`). Only the first sentence of (b) (`cash_out`) is free of the laws,
     as 0.3(d) already notes for a given reveal.
   - **0.13(c)**, second sentence (lines 656–657): "Under destruction, for `K` Galois, such a `T` exists
     for every `m`, and with harvest, for all large `w`, every pair of the lot … has `h.x ≥ 0` and
     `h.d ≥ −1`". The bound `h.x ≥ 0` is "cost by 0.10(a)", so it needs the pressure laws as well; the
     library's `bounds` is under `[Laws P]` with `[IsGalois ℚ K] [Destruction P] [Harvest P]`
     (`Sharp/Protocols/Floor.lean`).

   Why the hypothesis is not decorative: without the flow laws the cost of a context is an arbitrary
   function of the test, so the entropy of the join on the context of two desks need not dominate the
   entropy of one of them, and `ent(signal)` need not equal `ent(id)`; `gain ≥ 0` and `excess ≥ 0` then
   have no proof, and the routes written do not give one.

   Nothing downstream changes: every use is already under the pressure laws (0.11(b), 0.14, 1.4(c),
   1.5(d), 2.6(c), 2.7, 2.10, 3.13(b)), and so are the headlines. The smallest repair: open 0.9 with
   "Assume the pressure laws." (as 0.8 does); in 0.10 put "under the pressure laws" on the cost clause
   of (a), on the two gain inequalities and the flight of (b), on (c) and on (d), leaving the first
   sentence of (b) as it is; in 0.13(c) write "and with harvest and the pressure laws"; and add
   PressureLawsAndTaggedPackets §2.5 to the `*Needs:*` lines of 0.9 and 0.10 and to their sentences in
   the `### Dependencies` paragraph of Layer 0 (0.13 lists it already). With that, each statement has
   the hypotheses of the library declaration it cites, and each route's inputs are available.

Source independence: 12 passages compared with 2 sources, none shared beyond lists of hypotheses (longest run 8 words, in the restatement of Lemma 3.130 in the comparison of 2.10); largest share OAI26lib, cited in 29 of the 30 sections against 13 printed locators of OAI26RHE in 2 sections; contents compared with the file list of OAI26lib's `Sharp/Protocols` and with OAI26RHE 3.6.9–3.6.17: independent (each section gathers one to nine files, in an order the `*Needs:*` chain 1.1 → 1.5 → 2.6 → 2.7 → 2.9 → 2.10 → 3.11 → 3.12 → 3.13 → 3.14 → 4.15 forces; the manuscript's induction on the order and its oscillators have no section).

Research link: the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as read here. No refereed publication states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries the coarse step, the cut and the propagation theorem (read at commit 25d68c0); the field, number theory, passes on its own.

**Summary.** One finding (P2), one small correction and one format note. The repairs of round 1 are
all in place and introduced no error. The finding is of a class the first round did not test: the
hypotheses of each README statement were set beside the instance hypotheses of the library
declaration it cites, and sections 0.9 and 0.10 (with one sentence of 0.13(c)) state results for an
arbitrary setup that their own routes, and the library, obtain only under the pressure laws. Every
later section that uses them already assumes the pressure laws, so the repair is a hypothesis added
in three places and two `*Needs:*` lines; no headline changes. The whole README (1635 lines) and the
whole `Suggested.lean` (144 lines) were read again; the two Lean theorems agree clause for clause
with the library's proved structure `Solution` in `Sharp/LP.lean`.

## Round 1: the earlier remarks at this head

Neither pass of round 1 raised a finding. Their small corrections and format notes, checked one by one:

| remark of round 1 | state at this head | witness |
| --- | --- | --- |
| pass a, C01: `*Needs:*` lines omit the supplier sections of the hypotheses their statements name | repaired | 2.6 now ends "PressureLawsAndTaggedPackets §§2.1 and 2.5" (line 1011); 3.11 "§§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11" (lines 1243–1244); 3.13 "§§2.1 and 2.5" (line 1320); 0.5, 0.6, 0.8 carry §2.5; 0.14 carries §§2.1, 2.5, 2.6; the `### Dependencies` paragraphs agree. Each added id exists at the supplier's head and defines the hypothesis named (table below). The repair worked from the hypotheses the statements name, so it could not see a hypothesis that a statement does not name: that is S01 |
| pass a, C02: the second Check of 0.1 | repaired | "so the route of (c) gives nothing for such a band, and the definition of `Overlap` asks `a_r < b_l`" (lines 177–178); true: for the band `(1.4, 1.6)` neither piece of the cut at `3/2` is strictly inside `(1, 3/2)` or `(3/2, 2)` |
| pass a, C03: the locator of the width lemma | repaired | "the width lemma Sharp/LP/Seed.lean, Integral.width, Seed.integrate, Seed.precise" (lines 626–627) and the manifest's locator; the three declarations are in that file (OAI26lib, `Sharp/LP/Seed.lean`, `width`, `Seed.integrate`, `Seed.precise`) |
| pass a, N01: bare section signs in the scope paragraph | repaired | "(its §§1.3–1.4)", "(its §2.8)", …, "(its §5.8)" (lines 1553–1561) |
| pass a, N02, and pass b, N01: the abbreviation of the folder | repaired | "with `Protocols/` short for its folder `Sharp/Protocols/`" (line 102); no `PR/` remains in the README |
| pass b, C01: "cube of side 5" in the Check of 0.11 | repaired | "(the cube `abs(y) ≤ 5`)" (line 564) |

## C01 — 1.2(d) and 1.3(d) use the lane units of 0.10(a), which their `*Needs:*` lines do not list

`eu_N·H_x(X) ≤ limit_i` in 1.2(d) (line 845), and `eu_N`, `hu_N` in the tallies of 1.3(d) (lines
881–882), are the units `eu_N = 1/(#N·n_K L)` and `hu_N = a/(#N·L)` defined in 0.10(a) (line 478);
the `*Needs:*` lines of 1.2 and 1.3 list §§0.3, 0.6, 1.1 and §§0.1, 1.1, 1.2. The edge exists
through 1.1, which needs 0.10, so the build order is unaffected; a reader of 1.2 alone does not find
the definition. Add §0.10 to both lines and to the two sentences of the `### Dependencies` paragraph
of Layer 1.

## N01 — Three `*Needs:*` paragraphs are broken in mid-list

In 3.14 (lines 1366–1368), 4.15 (lines 1430–1432) and the `### Dependencies` paragraph of Layer 4
(lines 1522–1524) a line holds only "and 2.12;" or a single Mathlib name. Re-wrapping them changes
no word.

## Supplier citations of the `*Needs:*` lines

The whole README is new in this change, so every `*Needs:*` citation of another roadmap is listed.
PressureLawsAndTaggedPackets was read at its open head 4300cfd (its §§1.3–1.11, 2.1–2.3 and 2.5–2.13
in full, §5.8 and its consumers), RankAndOrderOfVanishing at its open head 12317da (§4.1).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10 and 2.1 | yes | yes | cut law and products law; `branch(v, 0)`, `signal`; `Tag_w`, `Carries`; `PowerTag`, `Vanish`; `Tagged`; the tag rule for Galois `K` |
| 0.2 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9, 2.2, 2.3 and 2.9 | yes | yes | flow laws with `ent ≤ rangeLog`; Probing's quiet clause; Grading's merge, image, kernel and block; `Upgrade` |
| 0.3 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5 and 2.6 | yes | yes | harvest's clause for `L` Galois and `κ : L → K` |
| 0.4 | PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5 and 2.12 | yes | yes | fresh desk `e = log#α`, `ht = 0`; tiling of volume `abs(d_F)^(1/2)` in the sup-ball of radius `r_F ≥ 1` |
| 0.5 | PressureLawsAndTaggedPackets §§1.8, 2.3 and 2.5 | yes | yes | |
| 0.6 | PressureLawsAndTaggedPackets §§2.3, 2.5 and 2.9 | yes | yes | the vanishing clause of `Upgrade` |
| 0.7 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | sensor clause, `e_x − e_y ≤ ℓ_b` |
| 0.8 | PressureLawsAndTaggedPackets §§1.7, 2.3, 2.5 and 2.9 | yes | yes | contexts, `Dom` with spectators, `Free` |
| 0.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | `Free`; §2.5 is missing (S01) |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.6 and 2.9 | yes | yes | `Scale` (`m ≤ L ≤ 2m`, `L` a power of `2`), `Fit` (`a/2 ≤ a_b`, `b_b ≤ 2a`, `b_b ≤ 1.7a_b`), `rate`; §2.5 is missing (S01) |
| 0.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6 and 2.12 | yes | yes | |
| 0.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.8 and 2.11 | yes | yes | `vol_K`, `feeG_b`, `span`, alphabets with `abs(har_σ) ≤ e^(w+g_σ)`; the cube clause of `Caps` |
| 0.14 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.9 and 2.11 | yes | yes | `SeedGate(D)` clause for clause: `Cube(Lw + LD log(2L/ε))`, the free read at `10 − rate − ε`, `w ≥ 0` |
| 1.1 | PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8 and 2.10 | yes | yes | designs with fibres of two; every clause of `Good` used in 1.1(d) |
| 1.2 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5 and 2.11 | yes | yes | second clause of `Caps`; destruction's caps for every `m` |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8 and 2.10 | yes | yes | `Gaussian(P)` with `B + g_i(σ) ≤ w_i`, `span` dividing the number of lanes |
| 1.4 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10 | yes | yes | the conclusion of "works" |
| 1.5 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5, 2.6, 2.9 and 2.10 | yes | yes | `#I ≤ DL(g + log L)` in hard mode |
| 2.6 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10 and 2.11 | yes | yes | `fee ≤ e^(−g)` soft, `fee ≤ Cg²` hard |
| 2.8 | PressureLawsAndTaggedPackets §2.11 | yes | yes | `Calibrated` with `m² target_K(b)` at `m = 1` |
| 2.9 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | `Gates(κ, C, D)`: for both modes, every scale and `g ≥ C`, some `B ≥ 1`, every `T`, all large `v` |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | `Coarse(κ)` clause for clause; destruction's second clause for Galois totally complex `K` |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes | yes | `P(σ)`, one constant on `[1, ∞)` |
| 3.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPackets §§2.5 and 2.12 | yes | yes | `discFactor` |
| 3.13 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | |
| 3.14 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.12 | yes | yes | both clauses of `Packets(P, C)`; the second has `w ≥ 0`, as the route of (e) uses |
| 4.15 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11 and 2.12 | yes | yes | `Engines(P, C)` quantifies over Galois totally complex `K` |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPackets §2.12 | yes | yes | comparison only |

Section 0.12 cites no other roadmap.

## Declarations of `Suggested.lean`

No `variable`, no `include`: every binder is in the declaration's own signature. No Lean was run in
this pass; each declaration was set beside the library's `Sharp/LP.lean`, where `theorem solution :
Solution` (`Sharp/LP/Solution.lean`) proves both clauses.

| declaration | README | library declaration compared | values on each side | result |
| --- | --- | --- | --- | --- |
| `Pair` | Conventions | `Pair` | fields `x`, `d : ℝ` | same |
| `Region` | Conventions | `Region` | `ℝ → ℝ → Set Pair` | same |
| `Exchange` | 0.12(a) | `Exchange` | five clauses; on `h = l = h′ = l′ = (0, 0)`, `t = 0`: `0 ≤ g`, `0 ≤ k` | same (`shiftH`, `shiftL` renamed) |
| `AtWidth` | 0.12(a) | `AtWidth` | `∃ D` before `∀ u`; `v ∈ Set.Ioc u 2`, so `log(8/(v − u)) ≥ log 4 > 0` and never `log(8/0)` | same |
| `Seed` | 0.12(a) | `Seed` | `∀ᶠ w`, then `∃ J`; the bound `D` of the high sets may grow with `w` (0.13(c) gives `w/L`) | same |
| `Reach` | 0.12(a) | `Reach` | on `R ≡ {(0, 0)}`: true iff `x ≥ 0` and `d ≥ 0` | same, not vacuous |
| `Hard` | 0.12(a) | `Hard` | `M⁻¹`; `M = 0` excluded by `M ≥ e^(t/10)` and `M ≥ 1` in the theorems | same |
| `Soft` | 0.12(a) | `Soft` | seven conjuncts, same order | same |
| `exists_reach_coarse` | 0.12(b) coarse | `Solution.coarse`, proved by `Coarse.main` with `factor C = 122C + 406C⁶` | `D` before `t`, `M`, `R`, `X`, `Θ`; `0 ≤ X ≤ Ct`, `1 ≤ Θ ≤ Ct`; charge `C(t + g)`; `Reach R (D*t) (exp (-10*t))` | same |
| `exists_reach_sharp` | 0.12(b) sharp | `Solution.sharp` | `D` depends on `C` only; `1 ≤ M`, `0 < p ≤ 1`, `0 ≤ X`, `1 ≤ Θ`, `1 ≤ g`; at `p = 1`, `p log(3/p) = log 3 > 0` | same |

Headline theorems of the README: the coarse step 2.10(b) with 2.10(c); the cut 3.11(c), (c′); the
payload 3.13(d) and the packets 3.14(e); the propagation theorem 4.15(b), (b′), (c′); the programme
0.12(b). The last is stated; the others mention setups, desks, batches and the interfaces of
PressureLawsAndTaggedPackets, which neither pinned library has, and the module docstring names each
with what it lacks. No padding, no `set_option`, no sorry'd data, `theorem` throughout, one Mathlib
import.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.9 payout; 0.10(a) cost, (b) gain and flight, (c), (d); 0.13(c) lot bounds | hypotheses of the statement against those of its route and of the library declaration | README: none, or WAPI, `K` Galois, harvest; routes: 0.8(a), 0.8(c), 0.4(c)–(d), 0.6(b), 0.3(d), all under the pressure laws or Grading; library: `[Laws P]` on `payout`, `gain_nonneg`, `step`, `gap`, `Wing.clip`, `stain`, `Fly.nonneg`, `bounds` | hypothesis missing | S01 |
| 0.4(b) boxes and chest | covolume; `ℚ`, `e^w = 100` | Hartley covolume `2^(r₂)·2^(−r₂)abs(d_K)^(1/2)`; upper: `log(1 + 2r/e^w) ≤ 2r/e^w`; lower: `log(1 − 2r/e^w) ≥ −4r/e^w` for `4r ≤ e^w`; `101` integers, `log 1.01 = 0.00995 ≤ 0.04` | holds | none |
| 0.10(a) | `((1, 1.5), 3, 4, 1)` | `p = 1/3`, `q = 1/4`; `(L/a)q_t = mμ_b` | holds | none |
| 0.11(a), (b) | `ℚ`, `n = 10`, `f = (3, 4)`; general | error `(e^w/2)Σ_(s≥1) n^(−s) = e^w/(2(n − 1))`; digits `0`, `0`; `log n ≤ w − v + 4r/e^v + 2e^(v−w)` and `(w + 1)/k < e^(v−w)` | holds | none |
| 0.12 Checks | `R ≡ {(0, 0)}`; `A = {(0, 0), (1, −1)}` | Seed, Hard, Soft hold with `t = 0`; `Reach` fails for `d < 0`; `B_A(s) = min(s, 1)` | holds | none |
| 0.12(b) coarse route | `z = 1/2` | `Y = 51X + 50Θ ≤ 101Ct`, `Y/z² ≤ 404Ct`; steps at `g = C`, `t^(1/4)`, `10t`: `10⁴t⁴(e^(−t^(1/4)) + e^(−t/10)) → 0` | consistent with `factor` | none |
| 0.13(a), (b) | one band; `b = (1, 3/2)` | `cost_low ≤ a·target + 200e^(−g) + 5p e^(−g)`; `deficit ≤ g + 1 − 1.4189 + 5e^(−g)`; edge bound `0.34977 ≥ 0.318257`; `2 log(6/p₀) ≤ 4 log(3/p₀)` iff `p₀ ≤ 3/2` | holds | none |
| 0.14(a), (b), (e) | `p = 1/3`, `r = 1/30000` | fit `1.5a + a/5000 ≤ 1.7a(1 − 1/5000)`; price step `≤ 4r(v − u)` at each end; `p(wing_k(1)) = 0.3333815`; fold: `(q_u − q)e_t ≤ 8r(w + 1)`, `ℓ_u − ℓ_b ≤ 3r`; seed pair cost `≤ (p + 16r)(R_K/2 + 4 log(3/p)) + 210(p/3)^10 ≤ starting(K)`, deficit `10 log(3/p) + 2 ≤ lag` | holds | none |
| 0.14(c) against the supplier's seed gate | bands | outer band `c` that of `s`, inner `b` that of `t`; `Gap` gives `a_c + εa ≤ a_b`, `b_b + εa ≤ b_c`; depths `10 − aμ_c = 10 − p_s`, `10 − rate − ε = 10 − (q_s + ε)` | agrees | none |
| 1.1 Check; 1.2(d); 1.3(c) | `ℚ(i)`, `(1, 3/2)`, `w = 0` | `0.070464 + 0.318257 = 0.388721 = 0.098844 + 0.289878`; `Σ_σ room + T e^(−room) + … ≤ vol_K(w_i) + 3·error_i`; `abs(σ(y))² = (har_σ² + har_σ̄²)/2` | holds | none |
| 2.6(b); 2.7(a), (c), (d) | hard and soft | hard: `(210C + 2 + 100Cτ²)ε + (11C + 10Cτ²)Δ`; `h′.d ≤ 14ε ≤ e^(−τ)`; `Δ ≤ h.d + 3ε + 3τ/L`; soft: `110Cε + 102ε + 4εΔ + 30ε²`; `v_out ≤ w − 6LCτ + 1 ≤ w − g`; `h′.d ≤ 13ε + 8Cτ`; second output `≤ 2p′(10Cτ + 18ε)` | holds | none |
| 2.10(a), (b) against `Coarse(κ)` | `t = 22`, `m = 2^14` | `prem(2g + log L) ≤ (A/2)(2g + t) ≤ A(t + g)`; `lag ≤ (3D + R_K + 20)·6t ≤ At`; `excess = cost·L/a = cost·L²e^(−t)`; `3n_K L e^(−10t) ≤ 6e^(−7.5t)`; `6634 ≤ 16384 ≤ 119748` | holds, and is the supplier's clause | none |
| 3.11 | choice of `r` | `e^w ≥ 4e`, so `w > 1`; `start_k + 16r(w + 1) = pR_K/2 + r(8R_K + 16(w + 1)) + 10p log(3/p)`; deficit `3e^(−g) + 4r` | holds | none |
| 3.12(b), (d) | `m = 3` | `mμ_(L·b)(L/q_t) = L/a`; `(L/q_t)p_t = L²/m`; `log(96/ℓ) ≤ 10 log(2/ℓ)`; `8⁶·64 + 13 = 16777229`; `80 ≤ e^(7g)` | holds | none |
| 3.13(b), (d) | `c = 1 + i` | `20e² ≤ e^(11g)`; loss `n_K(m e^(−g)/10 + e^(−g)/20 + 4e^(−12g))`; two dyes: `m(ℓ_l + ℓ_r) + n_K m e^(−g)/2` | holds | none |
| 3.14(a), (c), (d), (e) against `Packets` | `ℚ`, `C = 1` | `k = j⁻¹ ∘ ι`; carry in `𝒪_K` first, then (a); `2λ ≤ 8λ log(2/ℓ)`; `λ_ℚ = 4`, `D ≥ 4129`; both clauses match the supplier's, with `w ≥ 0` in the second | holds | none |
| 4.15(a), (b), (b′) | `ℚ(i)`, `ℚ(√−2)`, `ℚ(√2)` | `e(i)² = −1 < 0`; engines apply to `K₀ → F` and `F → F`, both fields Galois and totally complex; `D` is a function of `C` and of `λ_(K₀)` | holds | none |

## Checks run

Dependency check, as the brief gives it:

```
depcheck: 96 roadmaps, 414 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. Section check, as the brief gives it: it read the citations of
PressureLawsAndTaggedPackets and RankAndOrderOfVanishing against the heads 4300cfd and 12317da of the
open pull requests that add them, and ends

```
sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Ownership against open work

Searched by object (tags, batches, chests, wings, kites, the programme on regions of pairs, plans,
the cut, masks, payloads) in the roadmaps on main, the open heads and the board's packages.
PressureLawsAndTaggedPackets states the setting and the interfaces only, and no roadmap on main or
open states an object of Layers 0–4. The board's package of PressureLawsAndTaggedPacketsPartXI holds
an accepted design whose fourteen sections are those of Layer 0 here and which says it takes nothing
from this roadmap; the merge order has this roadmap first, so this roadmap is the owner, as its
`## Scope and ownership` says. What becomes of the other design is a question for the human
reviewers. The statements the design planned for suppliers (the working layer of the eleventh part;
the consequences of the flow laws and the lattice points in boxes; the Ruzsa inequality) are each
written as sections of this roadmap (0.1–0.14; 0.2(e) and 0.4(b); 0.8(a)), with the sentence saying
where the subject belongs; no gap is left.

## Verified sound

- Declarations read: 10 of 10. Sections read: 30 of 30 with every lettered clause.
- Locators verified: of OAI26RHE, 7 reopened (Theorem 3.24 at line 6194, the heading of §3.6 at line
  12384, Definition 3.127 at line 13360, Definition 3.128 at line 13389, Lemma 3.130 at line 13464,
  Definition 3.137 at line 14004, Lemma 3.138 at line 14097); of OAI26lib, `Sharp/LP.lean` in full,
  the declarations of `Sharp/LP/Solution.lean`, `Coarse.lean` and `Seed.lean`, and under
  `Sharp/Protocols` the files `Bid`, `Flight`, `Staining`, `Flying`, `Wings`, `Floor`, `Holds` and
  `Sealed` with the signatures of 22 further theorems named in the routes (`single`, `Cut.mask`,
  `Cut.payload`, `recode`, `packets`, `seed`, `fold`, `entropy_bound`, `dye`, `Mask.copy`,
  `available`, `trial`, `refund`, `coarse`, `Margin.withdraw`, `safe`, `sharp`, `descend`,
  `Fly.descend`, `cash_out`, `cut`, `propagate`). Apart from S01 the hypotheses agree.
- Checks tested: 30 of 30 recomputed, all correct.
- Sibling citations checked: 31 rows above.
- Mathlib declarations: 16 of those named were opened at the pin and exist under the names given
  (`exists_nat_pow_near` with `y^n ≤ x < y^(n+1)`, `NumberField.isTotallyComplex_of_algebra`,
  `Algebra.IsSeparable.of_integral`, `AlgHom.bijective`, `RingHom.toRatAlgHom`,
  `Polynomial.SplittingField.instNormal`, `.lift`, `.splits`, `NumberField.RingOfIntegers.rank`,
  `NumberField.InfinitePlace.embedding_of_isReal`, `.not_isReal_iff_isComplex`,
  `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`,
  `MeasureTheory.measure_biUnion_finset`, `Chebyshev.tendsto_theta_div_atTop`, `isGalois_iff`).
- Policy: the change touches only the package folder; no machine path, no pull-request number, no
  `gap:` token or "must provide" line in the README, the Lean file or the manifest; every section
  has a `*Needs:*` line and a locator; the abbreviation that read like "pull request" is gone.
- Filed text: 16 sections compared; departures: none. The sections 1.1–4.15 carry filed §§1–15
  with their hypotheses, constants and statuses (T1, T2, "proved in the formal library" on 2.8, 2.9,
  2.10(b), 3.11(c), 4.15(b)), 4.16 carries §16, and the Summary names the filed end goals. The
  citations of the eleventh, fourth and fifth parts filed under "Owned elsewhere" in board issue
  40999 are carried as Layer 0, as the rule for a supplier that is not on main prescribes; S01 is
  about those sections, which are not filed statements of this roadmap. 3.11(c′), 4.15(b′) and
  4.15(c′) stand beside the filed clauses, which stay targets.

## Not verifiable

- The T2 routes (0.2(d) separation, 0.14(c)–(d), 1.2(b), 1.4, 1.5(d), 2.6(c), 3.13(b), 3.14(c)) are
  outlines of the library's steps; their statements were checked against the library's signatures
  and against the sections that use them, not re-derived.
- The proof of the width lemma (0.12(c)) was not re-derived; its statement agrees with the library's
  `width`, and its constants were confirmed at `n = 2`.
- Whether 0.2(c) (`Holds` from carrying and dominance) needs only Grading, as the README states, or
  the full pressure laws, as the library's `of_dom` assumes, was not settled; every use is under the
  pressure laws.
- The Check of 3.14 "at `K = ℚ` with `r_ℚ = 1`" depends on the library's choice of tiling (the
  supplier says `r_F ≥ 1`, within `1` of the least radius); the arithmetic is right.
- No Lean was elaborated in this pass (read-only).

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- Second plan of Layer 0: the board's accepted design of PressureLawsAndTaggedPacketsPartXI states the same fourteen sections and lists this roadmap as their consumer; the merge order has this roadmap first. Decide which keeps them.
- Reuse: `Suggested.lean` has the declarations, field names and statements of `lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean` of github.com/openai/math (two fields and two binders renamed, docstrings rewritten). The filed text reports Apache-2.0; the licence file was not opened here.
- Both sources are machine-written and unrefereed; "proved in the formal library" was checked by reading statements and proof terms, not by building.
- `P(1/2)`, a prime count of Riemann-hypothesis strength, is a conclusion of 2.10(c) and 4.15(b) under destruction and the other interfaces, whose instances no roadmap on main or open states.
- The consumer list of PressureLawsAndTaggedPackets (open head 4300cfd) still describes a development in three parts; this README assigns the instances to its Parts III, IV, V and X, as the filed text does.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8df87f1ddeb35021947a0116b59c0ee68100942", "job": "RT-PressureLawsAndTaggedPacketsPartXII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
