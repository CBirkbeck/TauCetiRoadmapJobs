<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43939#issuecomment-8000965241 -->
Red team round 2 pass b (claude) of a8df87f

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 sources, none shared beyond lists of hypotheses (longest run 8 words, in the restatement of Lemma 3.130 in 2.10); largest share OAI26lib, cited in 29 of the 30 sections against 2 for OAI26RHE; contents compared with OAI26RHE 3.6.9–3.6.17 and with the file list of OAI26lib's `Sharp/Protocols`: independent (the sections gather one to nine files in the order the Needs lines force; the manuscript's induction on the order and its oscillators have no section).

**Research link:** the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; this rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as I read them. No refereed publication states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed), where I read the programme, the coarse step, the cut and the propagation theorem at commit 25d68c0; the field, analytic number theory, passes on its own.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Sections 0.9 and 0.10 and one sentence of 0.13(c) omit the pressure laws, and "under harvest, flying batches have cost `≥ 0`" is false without them

   An implementer who states these clauses with the hypotheses the README lists cannot prove them, and
   one of them is false. Sections 0.5, 0.6, 0.8 and 0.14 open with "Assume the pressure laws"; 0.9 and
   0.10 have no such line, and their clauses name their hypotheses one by one without it: 0.10(a)
   "under harvest, for `K` Galois, flying batches have cost `≥ 0`"; 0.10(b) "Under WAPI, for `K`
   Galois" for the gain and the flight; 0.10(c) for the gap and the clip; 0.10(d) "under WAPI, for `K`
   Galois" for the stain; the payout of 0.9 with no hypothesis; and in 0.13(c) "Under destruction, for
   `K` Galois, … and with harvest, … every pair of the lot … has `h.x ≥ 0`", where the next sentence
   begins "Under the pressure laws", so the reader takes the first as not assuming them.

   In the supplier, the flow laws are part of Grading (PressureLawsAndTaggedPackets §2.3: "the flow of
   `P` satisfies the flow laws"), not of a setup (its §1.9) and not of Harvest (its §2.6). Without them
   the costs of a setup are free data. Instance: a setup whose only desk `x` sits on a one-point
   alphabet, with `liquid = 0` (so `ht_x = 0`), cost `5` for the exact read of the identity at depth
   `1` and cost `0` for every other test. Then `e_x = 5` and `H_x(f) = 0` for every `f` with values in
   `J → 𝒪_L`, so both clauses of Harvest hold (`μ(e)·0 ≤ 0`, `wt·0 ≤ #J(…)`). The batch with desk `x`,
   one lane and the zero signal is tagged `(κ, b, m)` for every band and order (the projected signal of
   `0` is `0`) and lies in every cube, so it flies on every wing at every width; its cost is
   `a·excess/L = −(a/L)(mμ_high/n_K)·5 < 0`. The step that fails is `H_x(signal) = e_x` for an
   injective signal, which the route of 0.3(d) takes from the flow laws; 0.3 assumes Grading, 0.10 does
   not. The other clauses fail for the same reason or for want of the objects: merges and reveals exist
   only under Grading (0.2(a), (b)), `income ≤ H_y(mail)` (used for the signs in the payout) is the
   cold clause at `t = 0` with `cold_k(0) = 0`, a flow law, and `combine ≥ H_x(X)` and the Ruzsa
   inequality are stated in 0.8(a) under the pressure laws. The formal library carries the hypothesis
   on every one of these declarations: `Laws P` stands before `Bid.mm`, `total`, `payout` in
   `Protocols/Bid.lean`, before `Fly.nonneg` in `Protocols/Flying.lean`, before `gain_nonneg`, `step`,
   `Slim.gap`, `Wing.clip` in `Protocols/Flight.lean`, before `stain` in `Protocols/Staining.lean`, and
   before `Wing.bounds` in `Protocols/Floor.lean` (while `Wing.floor` there, the first sentence of
   0.13(c), has only `Destruction P`, as the README says).

   Every later use is made under the pressure laws (0.14, 2.6–2.10, 3.11–3.13), so no headline is
   affected. The smallest change: open 0.9 and 0.10 with "Assume the pressure laws.", as 0.5, 0.6, 0.8
   and 0.14 do; in 0.13(c) write "and with harvest and the pressure laws"; and add
   PressureLawsAndTaggedPackets §2.5 to the `*Needs:*` lines of 0.9 and 0.10 and to their sentences in
   the `### Dependencies` of Layer 0 (0.13 has it already). On the instance above the repaired clause
   no longer applies: the flow law "`t ≤ u + reveals(s)` implies `Q(v, s, t) ≤ Q(v, s, u)`" forces
   `H_x(signal) = e_x`, which `0 ≠ 5` violates. The clause of 0.10(b) on a given reveal (a batch
   flying at `w` from a mark, a cube and a reveal) and the withdrawal of 1.5(c) need no law, as 0.3(d)
   and the library's `cash_out` and `Margin.withdraw` say, and may keep their present hypotheses.

**Summary.** One finding (P2), one small correction and one format note. The six remarks of round 1
are all repaired at this head and no repair introduced an error. The new finding is a missing
standing hypothesis: sections 0.9 and 0.10 and one sentence of 0.13(c) state their results without
the pressure laws, and one of them (nonnegative cost under harvest alone) is false as stated. This
round I read every line of `packages/PressureLawsAndTaggedPacketsPartXII/README.md` (1635 lines) and
`Suggested.lean` (144 lines), set every section beside the supplier's text at the head of its pull
request, and set the statements of Layers 0–4 beside 67 files of the formal library, among them the
files of `Sharp/Protocols` that the round-1 passes had not opened.

Source independence: 14 passages compared with 2 sources, none shared beyond lists of hypotheses (longest run 8 words, in the restatement of Lemma 3.130 in 2.10); largest share OAI26lib, cited in 29 of the 30 sections against 2 for OAI26RHE; contents compared with OAI26RHE 3.6.9–3.6.17 and with the file list of OAI26lib's `Sharp/Protocols`: independent (the sections gather one to nine files in the order the Needs lines force; the manuscript's induction on the order and its oscillators have no section).

Research link: the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; this rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as I read them. No refereed publication states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed), where I read the programme, the coarse step, the cut and the propagation theorem at commit 25d68c0; the field, analytic number theory, passes on its own.

## The remarks of round 1 at this head

| remark | state | witness at this head |
| --- | --- | --- |
| pass a, C01: `*Needs:*` lines omit the supplier sections of the hypotheses named | repaired | 2.6 now ends "PressureLawsAndTaggedPackets §§2.1 and 2.5"; 3.11 "§§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11"; 3.13 "§§2.1 and 2.5"; 0.5, 0.6 and 0.8 list §2.5; 0.14 lists §§2.1, 2.5, 2.6; 1.2, 1.4, 1.5 list §2.1; 2.9 and 4.15 list §§2.1, 2.5, 2.6, 2.8. The `### Dependencies` sentences of Layers 0–4 agree with the lines (compared for all 30 sections). Sections 0.9 and 0.10, which that remark did not list, are the subject of S01. |
| pass a, C02: the second Check of 0.1 | repaired | "so the route of (c) gives nothing for such a band, and the definition of `Overlap` asks `a_r < b_l`" (0.1, Checks) |
| pass a, C03: no locator for the width lemma | repaired | 0.12 cites "the width lemma Sharp/LP/Seed.lean, Integral.width, Seed.integrate, Seed.precise"; I opened that file: `Integral.width` takes `AtWidth H L X K`, `1 ≤ K`, `0 ≤ X`, `2 ≤ n`, `z = 1/n` and gives `h.x ≤ X + 100z(X + K)`, `h.d ≤ (X + 100z(X + K))/z²`, as 0.12(c) states; its proof is by contradiction on the grid `scale i = z²/2^N·2^i`, `point j = z·scale 0·j`, as the route says. The manifest's locator lists `Seed`. |
| pass a, N01: bare section signs in the scope paragraph | repaired | "(its §§1.5–1.9)", "(its §2.8)", "(its §2.9)", "(its §2.10)"; no bare `(§` is left in the README |
| pass a, N02 and pass b, N01: the abbreviation `PR` | repaired | "with `Protocols/` short for its folder `Sharp/Protocols/`"; no `PR/` is left |
| pass b, C01: "cube of side `5`" | repaired | "(the cube `abs(y) ≤ 5`)" (0.11, Checks) |

No repair introduced an error: the added citations all carry the supplier's full name and the plural
sign, each cited section exists at the supplier's head and defines the hypothesis it is cited for
(table below), and the two checks of the brief report nothing.

## C01 — The Conventions name one of the three places where the coarse step uses caps

"The analytic input" says that the first clause of destruction "is the only clause that the coarse
step (2.10(b)) uses, through the floor inside the hard step (2.9(b))". That caps are the only
clause used is right; the channel is incomplete. The coarse step also uses caps through the seed law
(0.14(e): "Destruction enters only through `Caps(κ, m, ·)` and `Caps(κ, 1, ·)`", by the floor of
0.13(c)) and through the comfort of the plans of 2.9(a) (1.2(c)). The filed text, board issue 40999,
"The analytic input", names two channels ("through the floor of Part XI §13(c), and inside the hard
step of §9(b)"). Would read true as: "through the floor (0.13(c)) in the seed law (0.14(e)) and
through comfort and safety inside the hard step (2.9(a), (b))".

## N01 — The page given for the averaging over band endpoints

In "Comparison with the manuscript" of 2.10, "the averaging over band endpoints of 3.6.9 (p. 261,
the paragraph after Definition 3.127; …)": 3.6.9 and Definition 3.127 are on p. 261, but the
paragraph headed for that averaging stands on p. 262, after the remarks that follow the definition.
"(3.6.9, p. 261; its paragraph on averaging over band endpoints and Definition 3.128, p. 262)" would
send the reader to the right page.

## Verified sound

**Counts.** Declarations read: 10 of 10. Sections read: 30 of 30 with every lettered clause. Checks
recomputed: 31 of 31, all true and none vacuous. Locators verified: the 14 printed locators of
OAI26RHE the README gives, 67 files of OAI26lib with the declarations the README names in them, 19
Mathlib declarations at the pin. Sibling citations checked: 31 rows below.

**Suggested.lean.** No `variable` or `include`; each elaborated type is the declaration as written
(the ten elaborated signatures supplied with this pass agree, none has lost a binder).

| declaration | context | README | values compared | result |
| --- | --- | --- | --- | --- |
| `Pair` | none | Conventions | fields `x`, `d : ℝ` | same |
| `Region` | none | Conventions | `ℝ → ℝ → Set Pair` | same |
| `Exchange` | none | 0.12(a) | `0 ≤ t`; `g(1 + t)`; `l.d + k`; `h.d − t + k`; `l.d + t + k` | same |
| `AtWidth` | none | 0.12(a) | `∃ D` before `∀ u ∈ [0, 1]`; `v ∈ [0, 2]`; exchange for `v ∈ Set.Ioc u 2`, so `log(8/0)` never occurs; slack `Θ log(8/(v − u)) ≥ Θ log 4` | same |
| `Seed` | none | 0.12(a) | eventually in `w`, `J` chosen after `w` | same |
| `Reach` | none | 0.12(a) | frequently in `w`; on `R ≡ {(0, 0)}`: holds iff `x ≥ 0` and `d ≥ 0` | same, not vacuous |
| `Hard` | none | 0.12(a) | `C ≤ g`, `w ≤ w′`, `M⁻¹`; `M = 0` excluded by `M ≥ e^(t/10)` and `M ≥ 1` in the theorems | same |
| `Soft` | none | 0.12(a) | seven conjuncts in the README's order, `C * p * g` | same |
| `exists_reach_coarse` | `{C} (hC : 1 ≤ C)` | 0.12(b) coarse | `D` before `t`, `M`, `R`, `X`, `Θ`; `0 ≤ X ≤ Ct`, `1 ≤ Θ ≤ Ct`; charge `C(t + g)`; conclusion `(Dt, e^(−10t))` | same; the library's `Coarse.main` has `factor C = 122C + 406C⁶`, from fees `(406C⁶ + 2C)t`, `5Ct`, `14Ct` after `Reach(101Ct, 404Ct)` |
| `exists_reach_sharp` | `{C} (hC : 1 ≤ C)` | 0.12(b) sharp | `D` depends on `C` only; `M ≥ 1`, `0 < p ≤ 1`, `X ≥ 0`, `Θ ≥ 1`, `g ≥ 1` | same; the library's `solution` has `D = 16 + 20CA`, `G = 2A log(3/p)`, `e^(−G) ≤ p`, from `Iterate.clip` (`X + (4 + 10CG)p`, `e^(−2G)`) and `Iterate.up` (`+ 2e^(−G) + 16g⁶/M`) |

Headline theorems of the README: the programme (0.12(b)), the coarse step (2.10(b), (c)), the cut
(3.11(c), (c′)), the payload and the packets (3.13(d), 3.14(e)), the propagation theorem (4.15(b),
(b′), (c′)). The first is stated; the others mention setups, desks, batches and the interfaces of
the supplier, which neither pinned library has, and the module docstring names each with what it
lacks. Nothing is padding: eight carriers and two theorems, none of which follows from one library
lemma. No `set_option`, no sorry'd data, `theorem` throughout, one Mathlib import, no line over 100
characters.

**The adversarial pass.** Values computed on each side.

| statement | instances tried | values | result | change |
| --- | --- | --- | --- | --- |
| 0.1(c) overlap | band `(1.4, 1.6)` in `b = (1, 2)` with `l = (1, 1.5)`, `r = (1.4, 2)`, cut at `1.45`; then `r = (1.5, 2)` | `(1.4, 1.45)` strictly inside `l`, `(1.45, 1.6)` strictly inside `r`; at `a_r = b_l` neither piece is strictly inside | holds; the library's `Overlap.tag` uses the same case split | none |
| 0.1(d) split | `b = (1, y)`, `1 < y ≤ 2`, `s → (1 + y)/2` | `ℓ_b/ℓ_l → 2` as `y → 1`, `1.71` at `y = 2`; `2y/3 < (1 + y)/2` iff `y < 3`; at `y = 2`: `log 1.5 + log(4/3) = log 2`, `1/3 + 1/6 = 1/2`; for `Y < 0`, `(μ_l + μ_r)Y < μ_b Y < μ_b(Y + 1)` | holds | none |
| 0.2(e) triangular law | Shannon model | `H(f + g, u) = H(u) + H(f + g ∣ u) ≥ H(u) + H(f)` | holds; `ent_triangular` in `Flow/Motion.lean` | none |
| 0.4(b), chest | `ℚ`, `e^w = 100`; general | `(e^w − 2r)(e^w + 4r) = e^(2w) + 2re^w − 8r²  ≥ e^(2w)` iff `4r ≤ e^w`; `101` integers, `log 1.01 = 0.00995 ≤ 0.04`; variant `201`, `0.698` | holds; `box_upper`, `box_lower`, `ball_exp` in `Analytic/Box.lean` agree | none |
| 0.7(c) | `δ = ε/(#T + 1)` | loss `#T·#N(log 2 + δ) ≤ #N(#T log 2 + ε)`; `b_i ⊆ c_i` since `b ≤ 2a < 2ae^δ` | holds | none |
| 0.8(a) Ruzsa | independent `X`, `Y`, `Z` | `H(Y) + H(X + Z) ≤ H(X + Y, X + Z) = H(X + Y, Z − Y) ≤ H(X + Y) + H(Z − Y)` | sign of `−Y` right | none |
| 0.9 payout | the free-data setup of S01; both alternatives | without the flow laws `income ≤ H_y(mail)` has no proof; with them: losses sum `≤ Δ + E`, `Σp_i loss_i ≤ qΔ + DE` | hypothesis missing | S01 |
| 0.10(a) | wing `((1, 1.5), 3, 4, 1)`; the setup of S01 | `p = 1/3`, `q = 1/4`, `a·m·μ_high = 1/4`; `0.405 ≤ 0.667 ≤ 1.622`; fuel between `w/L − R_K/2 − 1` and `w/L`; cost `−(a/L)(mμ_high/n_K)·5 < 0` under harvest alone | cost `≥ 0` false without Grading | S01 |
| 0.11(a), (b) | `ℚ`, `n = 10`, `k = 2`, `f = (3, 4)` | `roll = (0, 3, 34)`, digits `0`, `0`; errors `0.4`, `0.34 ≤ 10/18 = 0.556`; `log n ≤ w − v + 4r/e^v + 2e^(v−w)` from `−log(1 − x) ≤ 2x`, `x ≤ 1/2` | holds; `Cashbox.close`, `Shift.descend` agree | none |
| 0.12(c) | weights `1, s, s, (1 − z)s` on the four clauses | `t`-terms `−s + (1 − z)s = −zs·t ≤ 0`; `k`-terms `(3 − z)sk`; `wd(2s) − wd(s) = 3Θs(log(8/(zs)) + 4 − 2 log 2) ≥ zs + 3Θs log(8/(zs))`; `(1 − z)(2 − z) + z(1 − z) = 2(1 − z)` | holds; `exchange_point`, `w_step`, `exchange` agree | none |
| 0.12 Checks | `R ≡ {(0, 0)}`; `A = {(0, 0), (1, −1)}` | Seed, Hard, Soft hold with `t = 0`; `B_A(s) = min(s, 1)` | true | none |
| 0.13(a), (b) | `(1, 3/2)`, `ℚ(i)`; general band with `a = 1`, `b = y` | edge bound is `log y ≤ y − 1`; `0.318257 ≤ 0.349768`; target `0.098844 ≤ 1.580`; cost `≤ a·target + 200e^(−g) + 10e^(−g)`; deficit `≤ g + 1 − 1.419 + 5e^(−g)` | holds; `Single.lean`, `BandCost.lean` agree | none |
| 0.14(a), (b), (c), (e) | `p = 1/3`, `r = 1/30000`, `u = 1` | `p(wing_k(1)) = 1.0000333 − 0.6666519 = 0.3333815 ≤ 0.3336`; `Gap` with equality at both ends; bid of the seeder: `eu_N·e_z = e_low(z)`, `hu_N·ht_z = h_low(z) = p_s e_low(z) + cost_low(z)`, `eu_N·#N·L·ε = ε/n_K ≤ ε`; `delay + R_K + 20 ≤ lag·log(8/(v − u))` since `log(3L/r) ≥ 11.4`, `log(8/(v − u)) ≥ 1.386` | holds; clause for clause with SeedGate of the supplier and with `Seeder`, `SeedRig.bid`, `Seed.budget` | none |
| 1.1(d), Check | `ℚ(i)`, `(1, 3/2)`, `w = 0` | `price ≤ C(1 − a_i/b_i) ≤ C/2`; both sides `0.388721`; without `−R_K/2`: `0.504246` | holds | none |
| 1.2(a), (d) | `m = 0`, `1` in Caps | `uₕρ₀ = 2·fee/(n_K L) = uₑω`; `Σ_σ(w_i + 2e^(−prec) + Te^(−room)) + … ≤ vol_K(w_i) + 3·error_i` | holds | none |
| 1.3(d) | the three tallies | `uₕ·wt_K·μ_i = price_i·uₑ`; `e_x ≥ #N(size + Σ(shelf_i − 9·error_i))`; ticket term `2·fee·size/(n_K L) = ω·cap` | holds | none |
| 1.4(b) fits | `abs(σ(goal − centre)) ≤ 1` | `abs(har) ≤ √2 ≤ 2e^(w_i − prec) ≤ e^(w_i)(e^(2e^(−prec)) − 1)` since `w_i ≥ B ≥ prec_i` | holds | none |
| 1.5(b) | coarse margin | `Σref_i ≤ DL(g + log L)·C(R_K/2 + 10)/L = prem·(g + log L)` | holds | none |
| 2.6(b), 2.7(a) | `g = L = 1`; soft, hard | `1.3679 ≤ 1.4447`; soft `110Cε + 102ε + 4εΔ + 30ε²`; hard `(210C + 2 + 100Cτ²)ε + (11C + 10Cτ²)Δ`; `1500Cτ³ ≤ Aτ⁴` | holds | none |
| 2.7(c), (d) | bounds on `v` | hard: `w′ = v + 2Lε`, `h′.d ≤ 14ε ≤ e^(−τ)`, `Δ ≤ h.d + 3ε + (2τ + 1)/L`; soft: `v_out ≤ w − 6LCτ + 1 ≤ w − g`, `h′.d ≤ 8Cτ + 13ε`, second cost `≤ q_t(10Cτ + 18ε) ≤ 60Cp′τ` | holds; `Update.hard`, `soft_step` agree | none |
| 2.10(a), (b), Checks | `t = 10`, `t = 22` | `L·drift ≤ e^(−3t)`; `6(3D + R_K + 20) ≤ 100(D + R_K + 20)`; `3n_K Le^(−10t) ≤ 3e^(−8t) ≤ e^(−t)`; `6634 ≤ 8192 < 10648 ≤ 16384 ≤ 119748` | holds; the conclusion is Coarse of the supplier, constant for constant | none |
| 3.11 | choice of `r` | `8rR_K + 16r(w + 1) ≤ p`; deficit `3e^(−g) + 4r ≤ 4e^(−g)`; `p + 10p log(3/p) ≤ 11p log(3/p)` iff `p ≤ 3/e` | holds | none |
| 3.12 | `m = 3`, `8`; `load(ℚ, 1, log 2, 1, 0, 1)` | `16 ≤ 36`, `64 ≤ 64`; `1.059660 + 1.442695 = 2.502355`; `log 48 = 3.87 ≤ 9 log 2 = 6.24`; `80 ≤ e^(7g)` | holds | none |
| 3.13 | `1 + i`; the two dyes | `har ∈ {2, 0}`; `20e² = 147.8 ≤ e^(11g)`; loss `n_K m e^(−g)(0.1 + 0.05 + 4e^(−11))`; `m e^(−g)/2 + n_K m e^(−g)/2 ≤ n_K m e^(−g)` | holds | none |
| 3.14(a), (d), (e) | `ℚ`, `C = 1`; `n_K = 2` | `k = j⁻¹ ∘ ι`, `j ∘ k = ι`; `λ + 2R_K ≤ 2λ ≤ 4λ log(2/ℓ)`; `D ≥ 4129`; `2e^(−6) = 0.0050` | holds; both clauses of Packets of the supplier are met | none |
| 4.15 | `ℚ(i)`, `ℚ(√−2)`, `ℚ(√2)` | `R = log 2`; Engines asks `K` Galois and totally complex, met by `K₀`, `K` and `F`; `D = k + 8λ + kλ⁶` with `k = 10⁸c(C) + 1`, as `propagate` in the library (OAI26lib lines 37–39) | holds | none |

**Sources.** OAI26RHE at its printed numbers: Theorem 3.24 (p. 122; `0 < l ≤ .61`, `m ≥ 1`,
`0 < ε ≤ 1`, an absolute constant; OAI26RHE line 6194), §3.6 (p. 242), 3.6.9 with its paragraph on
removing a lowest digit and Definition 3.127 (p. 261), Definition 3.128 (p. 262), Lemma 3.130
(p. 264; `t³ ≤ m ≤ 2e^(t/2)`, `ma = e^t`, `0 < θ < e^(−5t)`, the three applications at a fixed `g`,
`√t` and `3t`; line 13464), 3.6.11 (p. 266), 3.6.12 (p. 273) with the estimates (S), (H), (O) proved
together by induction along `m = Lq` (line 14013), Definition 3.137 (p. 274), Lemma 3.138 (p. 276)
with its two increments, 3.6.14 (p. 278), 3.6.16 (p. 282), 3.6.17 (p. 284), §3.8 (p. 287): each
supports what the README says of it. OAI26lib: every file the README names under
`Sharp/Protocols` (55 files) and `Sharp/LP` (7 files, `Sharp/LP.lean` among them), and
`Sharp/Target.lean`, `Sharp/Flowering.lean`, `Analytic/Box.lean`, `DeskTheory/Vanish.lean` and
`Flow/Motion.lean`, was opened and its statements set beside the README section that cites it; they
agree in hypotheses and constants, except for the hypothesis of S01.

**Mathlib at the pin.** `NumberField.isTotallyComplex_of_algebra`,
`Polynomial.SplittingField.instNormal`, `Algebra.IsSeparable.of_integral`, `AlgHom.bijective` (a
finite-dimensional simple ring), `RingHom.toRatAlgHom`, `exists_nat_pow_near` (`1 ≤ x`, `1 < y`),
`Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`,
`MeasureTheory.measure_biUnion_finset`, `NumberField.RingOfIntegers.rank`,
`NumberField.InfinitePlace.embedding_of_isReal`, `NumberField.InfinitePlace.not_isReal_iff_isComplex`
and `Chebyshev.tendsto_theta_div_atTop` exist under these names with the statements the README
gives; `Polynomial.SplittingField.lift` and `.splits`, `isGalois_iff`, `NumberField.IsTotallyComplex`
and `MeasureTheory.measure_mono` were found by name.

**Supplier citations.** Read at the heads of the pull requests that add the two suppliers.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10 and 2.1 | yes | yes | cut law; `branch(v, 0)` and `signal`; `Tag_w`, Carries; `PowerTag`, "inside" strict; `Tagged`; the tag rule for `K` Galois |
| 0.2 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9, 2.2, 2.3 and 2.9 | yes | yes | products law, ghost components, forward worlds, tests, Dom and contexts, the flow laws, Probing's quiet law, Grading's merge, image, kernel and block, `Upgrade` |
| 0.3 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5 and 2.6 | yes | yes | harvest's clause for a Galois field mapped into the field of the setup |
| 0.4 | PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5 and 2.12 | yes | yes | `ent ≤ rangeLog`; the tiling of volume `abs(d_F)^(1/2)` in the sup-ball of radius `r_F ≥ 1` |
| 0.5 | PressureLawsAndTaggedPackets §§1.8, 2.3 and 2.5 | yes | yes | kernel's budget and subgradient clause |
| 0.6 | PressureLawsAndTaggedPackets §§2.3, 2.5 and 2.9 | yes | yes | monotone tickets; the vanishing clause of `Upgrade` |
| 0.7 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | sensor clause, loss at most `ℓ_b`, no condition on the band |
| 0.8 | PressureLawsAndTaggedPackets §§1.7, 2.3, 2.5 and 2.9 | yes | yes | contexts, merge with spectators, `Free` |
| 0.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | `Free`; §2.5 is missing (S01) |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.6 and 2.9 | yes | yes | `Scale`, `Fit`, `rate`; §2.5 is missing (S01) |
| 0.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6 and 2.12 | yes | yes | `r_F` |
| 0.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.8 and 2.11 | yes | yes | `edge`, `target_K`; the coupon with `B + g ≤ w`, `span(g)` lanes; the cube clause of Caps |
| 0.14 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.9 and 2.11 | yes | yes | SeedGate, clause for clause |
| 1.1 | PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8 and 2.10 | yes | yes | every clause of Good the route of (d) uses |
| 1.2 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5 and 2.11 | yes | yes | both clauses of Caps |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8 and 2.10 | yes | yes | alphabets, the desk of the coupon, Forecast |
| 1.4 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10 | yes | yes | the conclusion of "works" |
| 1.5 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5, 2.6, 2.9 and 2.10 | yes | yes | `#I ≤ DL(g + log L)` in hard mode |
| 2.6 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10 and 2.11 | yes | yes | `fee ≤ e^(−g)` soft, `fee ≤ Cg²` hard |
| 2.8 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Calibrated at `m = 1` |
| 2.9 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | Gates: `B ≥ 1`, every `T`, all large `v`, every fitting band |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | Coarse; the second clause of destruction for Galois totally complex `K` |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes | yes | `P(σ)`, one constant on `[1, ∞)` |
| 3.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPackets §§2.5 and 2.12 | yes | yes | `discFactor` |
| 3.13 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | |
| 3.14 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.12 | yes | yes | both clauses of Packets; the second asks `w ≥ 0`, `B ⊆ ℤ` |
| 4.15 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11 and 2.12 | yes | yes | Engines |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPackets §2.12 | yes | yes | comparison only |

Named in prose and checked: PressureLawsAndTaggedPackets §2.13 (caps from the pressure laws and
rebates), §5.8 (destruction under WAPI from the pressure laws, harvest and rebates) and §§5.3–5.4
(shadows). RankAndOrderOfVanishing cites no section of this roadmap; there is no cycle.

**Dependency check.**

```
depcheck: 93 roadmaps, 405 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership and duplication.** Searched by object (the programme on regions of pairs, the seed law
at one width, lattice points in Hartley boxes, the Ruzsa inequality for flow entropies, perturbation
plans, the cut, masks and payloads) in the roadmaps on main, the open pull requests and the pinned
libraries: no owner outside this family. TateShafarevichFiniteness, ZerosOfEllipticLFunctions and
RankAndOrderOfVanishing, named as end goals, exist; SimultaneousArithmeticRealization,
InterpolationAtRetainedPlaces and the other parts are packages on the board and are called planned.
The three statements the design planned for a supplier (the working layer; the consequences of the
flow laws with the lattice counts; the Ruzsa inequality) are written as sections of this roadmap
(0.1–0.14; 0.2(e) and 0.4(b); 0.8(a)) with the sentences saying where their subject belongs. The
pull request changes only the package folder.

**Policy.** No gap token, no contract left to a supplier, no pull-request number, no machine path,
no line number of a source or of a library file in the README, the Lean file or the manifest.

Filed text: 16 sections compared (and the five preamble paragraphs); departures: none. Sections 1–16
of the filed text, board issue 40999, stand at 1.1–1.5, 2.6–2.10, 3.11–3.14 and 4.15–4.16 with their
hypotheses, constants and statuses (T1, T2 and "proved" on filed §§8, 9, 10(b), 11, 15(b)); the
letters `u`, `h`, `θ`, `rate`, `ρ_i`, `x` of filed §1(b) are renamed `uₑ`, `uₕ`, `ω`, `ρ₀`, `dep_i`,
`η`, with the same formulas. The filed citations of the eleventh, fourth and fifth parts are the
sections of Layer 0. The filed citation of Part I §16(d) on the Needs lines of filed §§10 and 15 is
carried in the text of 2.10(c), 4.15 and the Conventions as PressureLawsAndTaggedPackets §5.8 and is
left off the Needs lines because destruction is a hypothesis there. 3.11(c′), 4.15(b′) and 4.15(c′)
stand beside the filed clauses, which stay targets. S01 concerns Layer 0, which the filed text cites
and does not state.

## Not verifiable

- The proofs of the formal library: statements and the terms that fix constants were read as text;
  nothing was built, and "proved in the formal library" rests on that text.
- PressureLawsAndTaggedPackets §§1.3–1.6 and 2.2 against the T2 route of separation in 0.2(d): the
  statement agrees with the library's `vanish_of_sep`; the route's steps were not re-derived from the
  supplier's laws.
- What the planned parts would contain (the sentence of 4.15 that Gaussian coupons come "from the
  sensor laws … at a finite place of `F` of degree one", and the consumer sentences): no text of
  those roadmaps is among the inputs of this pass.
- The Check of 3.14 "at `K = ℚ` with `r_ℚ = 1`" is conditional on the library's choice of tiling;
  the supplier gives only `r_F ≥ 1`. The arithmetic is right.
- `DeskTheory/Core.lean`, `Analytic/Marker.lean` and `Analytic/Calibration.lean` of the formal library
  were not opened this round; what the README takes from them (reveals, `target`, the classes of
  calibration) was read in the supplier's §§2.3, 1.11 and 2.11 instead.
- No Lean was elaborated in this pass.

## Questions for the author

- none

## Source issues

- **Gap** in OAI26lib at `Sharp/LP.lean`, the comment headed "Intended proof of Solution", part "Coarse": the source says the middle hard step is taken at twenty times the logarithm of `t`; it should be the fourth root of `t`, as `Sharp/LP/Coarse.lean` proves it; affects nothing.

## For the human reviewers

- Two owners. Layer 0 (0.1–0.14) and the accepted design of PressureLawsAndTaggedPacketsPartXI on the board state the same fourteen sections; the merge order lists this roadmap first, the mathematics runs the other way.
- Licence. `Suggested.lean` agrees with `lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean` of github.com/openai/math in declaration names, field names, binders and statements (`shiftH`, `shiftL`, `L`, `K` renamed); the filed text reports Apache-2.0.
- Wording. The restatements of Lemma 3.130 (2.10) and of Theorem 3.24 (4.16) follow the manuscript's statements clause by clause, as comparisons of hypotheses; longest shared run 8 words (OAI26RHE lines 13464 and 6194).
- The supplier, at the head of its pull request, says planned Parts II and III would prove the coarse input and the packet estimates; this roadmap proves them and names other parts. That sentence of the supplier is out of date.
- Both sources are machine-written and unrefereed; `P(1/2)`, a prime count of Riemann-hypothesis strength, is a conclusion of 2.10(c) and 4.15(b) under destruction and the other interfaces.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8df87f1ddeb35021947a0116b59c0ee68100942", "job": "RT-PressureLawsAndTaggedPacketsPartXII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
