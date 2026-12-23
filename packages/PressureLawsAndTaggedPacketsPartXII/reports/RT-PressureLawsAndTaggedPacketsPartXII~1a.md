<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43939#issuecomment-7996197851 -->
Red team round 1 pass a (claude) of 2308123

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources, none shared beyond the hypotheses of Lemma 3.130 in the comparison of 2.10 (longest run 8 words, forced by the statement); largest share OAI26lib, 30 of 43 locator groups; contents compared with OAI26lib: the sections of Layers 1–4 group the files of `Sharp/Protocols` two or three to a section in their import order, an order the `*Needs:*` chain 1.1 → 1.5 → 2.6 → 2.7 → 2.9 → 2.10 → 3.11 → 3.12 → 3.13 → 3.14 → 4.15 forces; against OAI26RHE §3.6 (3.6.9–3.6.17): independent.

**Research link:** the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as read here. No refereed publication states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries the coarse step, the cut and the propagation theorem (read at commit 25d68c0); the field, number theory, passes on its own.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; three small corrections and two format notes, none blocking. The whole README
(1623 lines) and the whole `Suggested.lean` (144 lines) were read. Every numerical Check was
recomputed, the arithmetic of every T1 route in Layers 1–4 and of the Layer 0 routes listed below
was redone, the 13 printed locators of OAI26RHE were opened, the Lean statements were set beside the
formal library's, and every supplier section a `*Needs:*` line cites was opened at the supplier's
open head. Two questions are for the human reviewers: a second plan of Layer 0 exists on the board
(the accepted design of PressureLawsAndTaggedPacketsPartXI), and `Suggested.lean` reproduces a file
of the formal library declaration for declaration.

Findings: none.

## C01 — Several `*Needs:*` lines omit the supplier sections that define the hypotheses their statements name

A reader who takes one section with its `*Needs:*` line as its list of inputs is misled about what
the section assumes. The statements of 2.6(c), 3.11(c), 3.11(c′) and 3.13(b), (d) open with "Under
WAPI and the pressure laws" (3.11 also with harvest, Gaussian coupons, destruction and, in (c′),
`Calibrated(ι)`), yet their `*Needs:*` lines (lines 1007, 1238 and 1313) cite no section of
PressureLawsAndTaggedPackets at all. The same holds in part elsewhere: 0.5, 0.6 and 0.8 "assume the
pressure laws" and do not list §2.5; 0.14 uses WAPI and harvest in (c)–(e) and lists neither §2.1
nor §2.6; 1.2(d), 1.4(b)–(c) and 1.5(c)–(d) use WAPI and do not list §2.1; 2.9 and 4.15 name the
pressure laws, harvest and Gaussian coupons and list only §§2.10–2.11 (2.9) and §§2.10–2.12 (4.15).
I opened each of these supplier sections (WAPI at §2.1, the pressure laws at §2.5, harvest at §2.6,
Gaussian coupons at §2.8, `Calibrated` at §2.11): they exist and state what is used, and the README
names them in `## Scope and ownership` and in the supplier contracts, so nothing is unowned and the
edge to the supplier exists through other sections. The smallest change is to add the missing
sections to each line, for example `PressureLawsAndTaggedPackets §§2.1 and 2.5` to 2.6 and 3.13 and
`PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8 and 2.11` to 3.11, and the same to the matching
sentences of the `### Dependencies` paragraphs.

## C02 — The second Check of 0.1 shows that the route fails at `a_r = b_l`, not that the statement does

The Check (lines 175–177) ends "so the strict inequality `a_r < b_l` is needed". What it computes
is that a band inside `b = (1, 2)` with `3/2` in its interior is cut at `3/2` into two bands neither
of which is strictly inside `l = (1, 3/2)` or `r = (3/2, 2)`, so the argument of the route of 0.1(c)
gives nothing for that band. That is correct, but it is not an example of power tags on `l` and `r`
without a power tag on `b`. Would read true as: "so the route of (c) does not apply, and the
definition of `Overlap` asks `a_r < b_l`".

## C03 — The locators of 0.12 do not name the library file that holds the width lemma

The route of 0.12 cites `Sharp/LP.lean` and `Sharp/LP/Exchange.lean`, `Reach.lean`, `Coarse.lean`,
`Iterate.lean` and `Solution.lean` (lines 624–626), and the manifest's locator lists the same five
files. A reader who looks there for the width lemma of 0.12(c) (`Y = X + 100z(X + Θ)`, deficit
`Y/z²`) does not find it: `Exchange.lean` stops at the exchange inequality on infima, and
`Coarse.lean` imports `Sharp/LP/Seed.lean` and takes the lemma from it (`Seed.integrate`, applied at
`n = 2`). Add `Sharp/LP/Seed.lean, Seed.integrate` to the locators of 0.12 and to the manifest's
list.

## N01 — Bare section signs in `## Scope and ownership` collide with this roadmap's own numbers

In the paragraph "Stated by PressureLawsAndTaggedPackets and cited above" (lines 1542–1549), `(§2.8)`,
`(§2.9)`, `(§2.10)` and `(§§1.5–1.9)` mean the supplier's sections, while 2.8, 2.9, 2.10 and 1.5 are
also sections of this roadmap. Writing `its §2.8` and so on, as the first item of the list does,
removes the ambiguity.

## N02 — The abbreviation `PR` for the folder `Sharp/Protocols`

The Conventions introduce `PR` for a folder of the formal library and every route then cites
`PR/<File>.lean`. It reads like the usual abbreviation of "pull request"; `Protocols/<File>.lean`
would not.

## Ownership against open work

Searched by object (tags, batches, chests, wings, kites, the programme on regions of pairs, plans,
the cut, masks, payloads) in the roadmaps on main, the open heads and the board's packages.

- PressureLawsAndTaggedPackets (open head 4300cfd) states the setting and the interfaces only; its
  `Suggested.lean` declares none of `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`,
  `Soft`, and its namespace differs. No fully qualified name is shared.
- No roadmap on main states any object of Layers 0–4.
- The board's package of PressureLawsAndTaggedPacketsPartXI holds an accepted design whose sections
  1.1–5.14 are the same fourteen sections as Layer 0 here (same titles, same statements where I
  compared: 0.12(c) against its 4.12(c), 0.11 against its 4.11), and whose consumer list says this
  roadmap "is to use" them. The merge order lists this roadmap before that one, so by the rule of
  the earliest owner this roadmap owns Layer 0, as its `## Scope and ownership` says, and nothing in
  this package is to change; the question of what remains of the other design is put to the human
  reviewers below.
- PressureLawsAndTaggedPacketsPartIII, IV, V, VII and X exist on the board as filed targets without
  a design; the README calls them planned and gives them no ownership of anything it uses.

## Supplier citations of the `*Needs:*` lines

Read at the open head of PressureLawsAndTaggedPackets (4300cfd) and of RankAndOrderOfVanishing
(12317da).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes | the cut law and the products law of a signal model |
| 0.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | `branch(v, 0)`, `signal`, a ring map |
| 0.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | `Tag_w(F, U, v, n, f)`, `Carries` |
| 0.1 | PressureLawsAndTaggedPackets §1.9 | yes | yes | `Tag_x`, `PowerTag`, `Vanish`; "inside" is strict there, `⊆` here is weak and implies it for inner bands |
| 0.1 | PressureLawsAndTaggedPackets §1.10 | yes | yes | `Tagged` |
| 0.1 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the tag rule, for `K` Galois |
| 0.2 | PressureLawsAndTaggedPackets §§1.3–1.5 | yes | yes | products law, ghost components, forward worlds |
| 0.2 | PressureLawsAndTaggedPackets §§1.6–1.8 | yes | yes | tests, `Dom`, contexts, the flow laws with `ent ≤ rangeLog` |
| 0.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes | desks, `H_x`, `liquid` |
| 0.2 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Probing: `Quiet_(x_v)(id)` gives `e_x = 0` |
| 0.2 | PressureLawsAndTaggedPackets §2.3 | yes | yes | Grading: merge, image, kernel with budget and blocks |
| 0.2 | PressureLawsAndTaggedPackets §2.9 | yes | yes | `Upgrade` contains `Dom` and `Carries` |
| 0.3 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, `Cube`, the excess |
| 0.3 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule |
| 0.3 | PressureLawsAndTaggedPackets §2.3 | yes | yes | image desk, block |
| 0.3 | PressureLawsAndTaggedPackets §2.5 | yes | yes | `Laws` contains Grading |
| 0.3 | PressureLawsAndTaggedPackets §2.6 | yes | yes | the clause for `L` Galois and `κ : L → K`, weight `wt_L` |
| 0.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | `ent(f) ≤ rangeLog f` |
| 0.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | `Cube(w)` with the half |
| 0.4 | PressureLawsAndTaggedPackets §2.3 | yes | yes | fresh desk with `e = log#α`, `ht = 0` |
| 0.4 | PressureLawsAndTaggedPackets §2.5 | yes | yes | the pressure laws |
| 0.4 | PressureLawsAndTaggedPackets §2.12 | yes | yes | tiling of volume `abs(d_F)^(1/2)` in the sup-ball of radius `r_F ≥ 1` |
| 0.5 | PressureLawsAndTaggedPackets §§1.8 and 2.3 | yes | yes | see C01 for §2.5 |
| 0.6 | PressureLawsAndTaggedPackets §§2.3 and 2.9 | yes | yes | monotone tickets; the vanishing clause of `Upgrade` |
| 0.7 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | the sensor clause, loss `≤ ℓ_b`, no condition on the band |
| 0.8 | PressureLawsAndTaggedPackets §§1.7, 2.3 and 2.9 | yes | yes | contexts, merge with spectators, `Free` |
| 0.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | `Free` |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.6 and 2.9 | yes | yes | `Scale`, `Fit` (`a/2 ≤ a_b`, `b_b ≤ 2a`, `b_b ≤ 1.7a_b`), `rate` |
| 0.11 | PressureLawsAndTaggedPackets §2.12 | yes | yes | the radius `r_F` |
| 0.13 | PressureLawsAndTaggedPackets §1.11 | yes | yes | `edge`, `target_K` |
| 0.13 | PressureLawsAndTaggedPackets §§2.3 and 2.6 | yes | yes | fresh desk; harvest |
| 0.13 | PressureLawsAndTaggedPackets §2.8 | yes | yes | `vol_K`, `feeG_b`, `span`, alphabets, the coupon |
| 0.13 | PressureLawsAndTaggedPackets §2.11 | yes | yes | `Caps`, cube clause; destruction gives caps for every Galois `K` and every `m` |
| 0.14 | PressureLawsAndTaggedPackets §§2.8, 2.9 and 2.11 | yes | yes | `SeedGate(D)` with `Cube(Lw + LD log(2L/ε))` and the free read at `10 − rate − ε` |
| 1.1 | PressureLawsAndTaggedPackets §§1.9, 1.10 and 1.11 | yes | yes | |
| 1.1 | PressureLawsAndTaggedPackets §§2.8 and 2.10 | yes | yes | every clause of `Good` that 1.1(d) uses is there |
| 1.2 | PressureLawsAndTaggedPackets §§2.3, 2.5 and 2.11 | yes | yes | second clause of `Caps` (root mean squares) |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8 and 2.10 | yes | yes | `Forecast`, `prec_i(σ̄) = prec_i(σ)` |
| 1.4 | PressureLawsAndTaggedPackets §2.10 | yes | yes | the conclusion of "works" |
| 1.5 | PressureLawsAndTaggedPackets §§2.3, 2.6 and 2.10 | yes | yes | `#I ≤ DL(g + log L)` in hard mode |
| 2.7 | PressureLawsAndTaggedPackets §§2.10 and 2.11 | yes | yes | `fee ≤ e^(−g)` soft, `fee ≤ Cg²` hard |
| 2.8 | PressureLawsAndTaggedPackets §2.11 | yes | yes | `Calibrated` at `m = 1` |
| 2.9 | PressureLawsAndTaggedPackets §§2.10 and 2.11 | yes | yes | `Gates(κ, C, D)` with its `B` and "for every `T`, all large `v`" |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.10 and 2.11 | yes | yes | `Coarse(κ)` clause for clause; destruction's second clause for Galois totally complex `K` |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes | yes | `P(σ)`, one constant on `[1, ∞)` |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | yes | yes | `discFactor` |
| 3.14 | PressureLawsAndTaggedPackets §2.12 | yes | yes | both clauses of `Packets(P, C)` |
| 4.15 | PressureLawsAndTaggedPackets §§2.10, 2.11 and 2.12 | yes | yes | `Engines(P, C)` quantifies over Galois totally complex `K` |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPackets §2.12 | yes | yes | comparison only |

Sections 0.12, 2.6, 3.11 and 3.13 cite no other roadmap on their `*Needs:*` lines (C01 for the last
three).

## Declarations of `Suggested.lean`

No `variable` and no `include` in the file; every binder is in the declaration's own signature. No Lean
was run in this pass; each statement was read in the source text against the README.

| declaration | README | compared with | result |
| --- | --- | --- | --- |
| `Pair` | Conventions, 0.12(a) | two real fields `x`, `d` | agrees |
| `Region` | Conventions | `ℝ → ℝ → Set Pair` | agrees |
| `Exchange` | 0.12(a) | five clauses; on `h = l = h′ = l′ = (0, 0)`, `t = 0`: `0 ≤ g`, `0 ≤ k` needed and nothing else | agrees |
| `AtWidth` | 0.12(a) | `∃ D` before `∀ u` in `high`; `v ∈ (u, 2]` in `exchange`; slack `Θ log(8/(v − u)) ≥ Θ log 4` | agrees |
| `Seed` | 0.12(a) | eventually in `w`, `J` and `D` may depend on `w` | agrees |
| `Reach` | 0.12(a) | frequently in `w`; on `R = {(0, 0)}`: true iff `x ≥ 0` and `d ≥ 0` | agrees, not vacuous |
| `Hard` | 0.12(a) | `C ≤ g`, `w ≤ w′`, `M⁻¹`; junk value `M = 0` gives `M⁻¹ = 0`, excluded by `M ≥ e^(t/10)` and `M ≥ 1` in the theorems | agrees |
| `Soft` | 0.12(a) | seven conjuncts in the README's order | agrees |
| `exists_reach_coarse` | 0.12(b) coarse | `D` before `t`, `M`, `R`, `X`, `Θ`; hypotheses `0 ≤ X ≤ Ct`, `1 ≤ Θ ≤ Ct`, charge `C(t + g)` | agrees; equals `Coarse.main` of the library, `D = 122C + 406C⁶` (`factor`) |
| `exists_reach_sharp` | 0.12(b) sharp | `D` depends on `C` only; `M ≥ 1`, `0 < p ≤ 1`, `X ≥ 0`, `Θ ≥ 1`, `g ≥ 1` | agrees; equals `Solution.sharp`, proved by `solution` with `D = 16 + 20CA` |

Headline theorems of the README: the coarse step 2.10(b) with 2.10(c); the cut 3.11(c), (c′); the
payload 3.13(d) and the packets 3.14(e); the propagation theorem 4.15(b), (b′), (c′); the programme
0.12(b). The last is stated; the others mention setups, desks, batches and the interfaces, none of
which the pinned Mathlib or Tau Ceti has (searched Tau Ceti for a setup or packet structure: none),
and the module docstring names each with what it lacks. No padding: the file holds the eight
carriers and the two clauses, nothing else. No `set_option`, no `sorry` in a definition, `theorem`
throughout, one specific Mathlib import.

## Adversarial pass

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 0.1(d) split | `b = (1, 2)`, `s → 3/2` | `ℓ_l + ℓ_r → log 1.5 + log(4/3) = log 2`; `μ_l + μ_r → 1/3 + 1/6 = 1/2`; `y < 0`: `(μ_l + μ_r)y < μ_b y < μ_b(y + 1)` | holds |
| 0.2(a) reveal | budget at zero depths, empty request | `liquid_k(t) + r ≤ liquid_x(t + exact(0, f)) ≤ liquid_x(t)` by monotone tickets | holds |
| 0.4(b) boxes | covolume in Hartley coordinates | `2^(−r₂)·abs(d)^(1/2)·2^(r₂) = abs(d)^(1/2)`; chest: `(e^w − 2r)(1 + 4r/e^w) = e^w + 2r − 8r²/e^w ≥ e^w` iff `e^w ≥ 4r` | holds |
| 0.4 Check | `K = ℚ`, `e^w = 100` | 101 integers, `log 1.01 = 0.00995 ≤ 0.04`; wrong cube: 201, `0.698` | holds, separates the convention |
| 0.8(a) Ruzsa | route | triangular law with `c` the context of `y`, `u = X + Z`; map `(p, q) ↦ (p, q − p)`; agrees with `H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y)` after `Y ↦ −Y` | holds |
| 0.9 payout | both alternatives | sum of losses `= M + Σv_i − e₀e_y + Δ ≤ Δ + E`; `(D − q)Δ ≤ D·loss_mail + Σ(D − p_i)loss_i`; first alternative `q = D` needs only `p_i ≤ D` | holds |
| 0.10(a) wing | `((1, 1.5), 3, 4, 1)` | `p = 1/3`, `q = 1/4`, `a·m·μ_high = 3·(1/3)/4 = 1/4`; `p ≤ a/a_b ≤ 2`; `ℓ_b ≤ b_bμ_b ≤ 2p ≤ 4a_bμ_b ≤ 4ℓ_b`; fuel between `w/L − R_K/2 − 1` and `w/L` | holds |
| 0.10(b) flight | from the payout | `cost(z) ≤ hu·r + ε − q_t(e_t(x) + gain)` and `hu·r ≤ hu·ht_x + C + q′·gain + DE + sp(gain + E) − Σcredit` | holds |
| 0.11(a) register | `K = ℚ`, `n = 10`, `f = (3, 4)` | `roll = (0, 3, 34)`, digits `0, 0`, errors `0.4`, `0.34 ≤ 10/18`; in general `Σ_(s≥1) n^(−s)·e^w/2 = e^w/(2(n − 1))` | holds |
| 0.11(b) descent | against the library | `Shift.lean`, `descend`: loss `n_K(w − v + 4r_K/e^v + 3e^(v−w))`, `k > (w + 1)e^(w−v)` | agrees |
| 0.12 Check | `R ≡ {(0, 0)}` | `Seed`, `Hard`, `Soft` hold; `Reach(R, x, d)` fails for `d < 0` | holds |
| 0.12(c) exchange inequality | sum of the four clauses | terms in `t`: `zs − s + (1 − z)s = 0`; constants `(3 − z)s` on both sides; `wd(2s) − wd(s) = 3Θs(log(8/(zs)) + 4 − 2 log 2) ≥ zs + 3Θs log(8/(zs))`; `(1 − z)(2 − z) + z(1 − z) = 2(1 − z)` | holds |
| 0.13(a) | one band, zero centres | `cost_low ≤ a·target + 100(a/a_b)e^(−g) + 5p·e^(−g) ≤ a·target + 210e^(−g)`; `deficit ≤ g + 1 − 1.419 + 5e^(−g) ≤ g + 2` | holds |
| 0.13(c) floor | cube clause of Caps | `deficit ≥ −Te^(−w)/L`; zero pair: `e = 0`, `ht = 0`, deficit `= fuel ≤ w/L` | holds; agrees with `Floor.lean`, `floor`, `bounds`, `zero` |
| 0.14(a) kite | `p = 1/3`, `r = 1/30000`, `u = 1` | `p(wing_k(1)) = 1.0000333 − 0.6666519 = 0.333381 ≤ 0.333600`; fit: `1.5a + a/5000 ≤ 1.7a(1 − 1/5000)` | holds |
| 0.14(e) seed | `g = 10 log(3/p)` | cost `≤ (p + 16r)R_K/2 + 8p log(3/p) + 210(p/3)^10 ≤ starting(K)`; deficit `10 log(3/p) + 2 ≤ 12 log(3/p) ≤ lag` | holds; `Seed.lean`, `seed`, `lag` agree |
| 1.1 Check | `ℚ(i)`, `(1, 3/2)`, `w = 0` | `0.070464 + 0.318257 = 0.388721 = 0.098844 + (1/6)(2.144730 − 0.405465)`; in general the two sides are `μ_b(w + (1 − γ)/2) + edge(b)` | holds |
| 1.2(b) postage | `F ⊇ K` | `2·[F : K]·d₀/n_F = 2·wt_K·d₀ = ρ₀` | holds |
| 1.2(d) | unmarked and marked | `Σ_σ(w_i + 2e^(−prec) + Te^(−room)) + n_K((1 + log 2π)/2 − R_K/2) ≤ vol_K(w_i) + 3·error_i ≤ shelf_i + ℓ_(b_i)` | holds |
| 1.3(d) tallies | | `uₕ·wt_K·μ = price_i·uₑ`; `e_x ≥ #N(size + Σ(shelf_i − 9·error_i))` | holds |
| 1.5(b), (c) | | `Σ ref_i ≤ DL(g + log L)·C(R_K/2 + 10)/L = prem·(g + log L)`; withdrawal as `ε′ → 0` with `spread ≥ ε` | holds |
| 2.6(b) | `g = L = 1` | `1.367879 ≤ 1.444668` | holds |
| 2.7(a) | soft, hard | soft: `110Cε + 102ε + 4εΔ + 30ε²`; hard: `(210C + 2 + 100Cτ²)ε + (11C + 10Cτ²)Δ ≤ 312Cτ²ε + 21Cτ²Δ`; `1500Cτ³ ≤ Aτ⁴` | holds |
| 2.7(c), (d) | gaps and deficits | hard: `w′ = v + 2Lε`, `h′.d ≤ 14ε ≤ e^(−τ)`, `Δ ≤ h.d + 3ε + (2τ + 1)/L`; soft: `v_out ≤ w − 6LCτ + 1 ≤ w − g`, `h′.d ≤ 8Cτ + 13ε ≤ Aτ`, second output `≤ q_t(8Cτ + 2τ + 18ε) ≤ 60Cp′τ` | holds |
| 2.8 | steps (1)–(4) | `abs(shelf_i − n_K·wall_i) ≤ n_K(R_K/2 + B + 6)`; `Σ(ref_i − r_i) = #I·ε/B ≤ ε` | holds |
| 2.10(a), (b) | `t = 10`; `t = 22`, `m = 2^14` | `La = e^t`; `L·drift ≤ e^(−3t)`; `log(3L/r) ≤ 6t`; `6(3D + R_K + 20) ≤ 100(D + R_K + 20)`; `3n_K L e^(−10t) ≤ e^(−t)`; `6634 ≤ 16384 ≤ 119748`, `8192 < 10648` | holds; agrees with `Coarse.lean`, `Studio.reach_coarse`, `Studio.coarse`, `Studio.calibrate` |
| 3.11 | choice of `r` | `start_k + 16r(w + 1) = pR_K/2 + r(8R_K + 16(w + 1)) + 10p log(3/p) ≤ pR_K/2 + p + 10p log(3/p)`; deficit `3e^(−g) + 4r ≤ 4e^(−g)` | holds; agrees with `Cut.lean`, `Cut`, `stretch`, `cutRate`, `cut` |
| 3.12(a), (b), (d) | `m = 3`, `m = 8` | `16 ≤ 36`, `64 ≤ 64`; `h = (L/a)(q_t e_t + cost_t)`; `log(96/ℓ) ≤ 10 log(2/ℓ)`; `8⁶·64 + 13 = 16777229`; `8m e^(−8g) ≤ m e^(−g)/10` | holds |
| 3.13(a), (b), (d) | `c = 1 + i` | `har ∈ {2, 0}`; `20e² ≤ e^(11g)`; loss `m e^(−g)(0.1 + 0.05 + 4e^(−11)) ≤ m e^(−g)/4` | holds |
| 3.14(c) recode | `F` not Galois | carry in `𝒪_K` first (tag rule for `K`), then 3.14(a) on the merged desk: no tag rule for `F` is used | holds as stated |
| 3.14(d), (e) | `K = ℚ`, `C = 1` | `λ = 4`, `D ≥ 4129`; `n_K e^(−2n_K g) ≤ e^(−g)`; `2λ ≤ 4λ log(2/ℓ)` | holds |
| 4.15(a), (b), (b′) | `ℚ(i)`, `ℚ(√−2)`, `ℚ(√2)` | `e(i)² = −1 < 0`; engines apply to `K₀ → F` and `F → F` because both fields are Galois and totally complex | holds; agrees with `Propagate.lean`, `propagate` (OAI26lib line 32) and `Flowering.lean`, `Propagate` |

## Verified sound

- Declarations read: 10 of 10. Bold targets and lettered clauses read: all of 0.1–0.14, 1.1–1.5,
  2.6–2.10, 3.11–3.14, 4.15–4.16.
- Locators verified: 13 of 13 printed locators of OAI26RHE (Theorem 3.24 at line 6194, p. 122; §3.6
  at line 12384, p. 242; 3.6.9 at line 13320 and Definition 3.127 at line 13360, p. 261; Definition
  3.128 at line 13389, p. 262; Lemma 3.130 at line 13464, p. 264; 3.6.11 at line 13590, p. 266;
  3.6.12 at line 13981, p. 273; Definition 3.137 at line 14004, p. 274; Lemma 3.138 at line 14097,
  p. 276; 3.6.14 at line 14181, p. 278; 3.6.16 at line 14374, p. 282; 3.6.17 at line 14515, p. 284;
  §3.8 at line 14648, p. 287). Of OAI26lib, the declarations of `Sharp/LP.lean`, `Sharp/LP/Reach.lean`,
  `Sharp/LP/Exchange.lean`, `Sharp/LP/Coarse.lean`, `Sharp/LP/Solution.lean`, and of `Coarse.lean`,
  `Cut.lean`, `Seed.lean`, `Floor.lean`, `Dock.lean`, `Shift.lean`, `Propagate.lean` under
  `Sharp/Protocols`, `Sharp/Flowering.lean` and `DeskTheory/API.lean` were opened and agree with the
  README where it names them.
- Checks tested: 30 of 30 recomputed (0.1 two, 0.4 one, 0.10 two, 0.11 one, 0.12 two, 0.13 one, 0.14
  two, 1.1 two, 1.2 one, 2.6 one, 2.7 two, 2.8 one, 2.10 two, 3.11 two, 3.12 three, 3.13 one, 3.14
  two, 4.15 two); all correct in their values; C02 on the wording of one.
- Sibling citations checked: 50 rows above, all found and all stating what is used.
- Mathlib declarations: the 26 named in the supplier contracts exist at the pin under the names
  given (`NumberField.IsTotallyComplex`, `MeasureTheory.measure_mono`, `NumberField.isTotallyComplex_of_algebra`, `Polynomial.SplittingField.instNormal`,
  `Polynomial.SplittingField.lift` and `.splits`, `isGalois_iff`, `Algebra.IsSeparable.of_integral`,
  `NumberField.InfinitePlace.embedding_of_isReal` and `.not_isReal_iff_isComplex`,
  `RingHom.toRatAlgHom`, `AlgHom.bijective`, `NumberField.RingOfIntegers.rank`, `exists_nat_pow_near`,
  `MeasureTheory.measure_biUnion_finset`, `Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`,
  `Real.one_sub_inv_le_log_of_pos`, `Chebyshev.tendsto_theta_div_atTop`, and the notions of 0.12).
- Policy: the pull request changes only the package folder; no machine path, no pull-request
  number, no `gap:` token or "must provide" line in the README, the Lean file or the manifest; every
  section has a `*Needs:*` line and a locator.
- Dependency check, run as the brief gives it: `depcheck: 96 roadmaps, 414 edges, 0 problem(s)`; no
  UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 250ca92d2601 (CYCLE, UNRESOLVED and HELD, NO-NEEDS
  and UNSECTIONED (a roadmap new to main) block)`, the citations read against the open heads of
  PressureLawsAndTaggedPackets and RankAndOrderOfVanishing.
- Supplier statements the design planned (the working layer of the eleventh part; the consequences
  of the flow laws and the lattice points in boxes; the Ruzsa inequality): each is written as a
  section of this roadmap (0.1–0.14; 0.2(e) and 0.4(b); 0.8(a)), with the sentence saying where its
  subject belongs (the opening of Layer 0 and `## Scope and ownership`). No gap is left.
- Filed text: 16 sections and 5 preamble paragraphs compared; departures: none. The citations of
  the eleventh part §§1–14, of the fourth part §8 and of the fifth part filed in the "Owned
  elsewhere" paragraph of board issue 40999 are carried as sections of Layer 0, as the supplier rule
  prescribes for a supplier that is not on main. Statuses T1 and T2 and "proved in the formal
  library" (filed §§8, 9, 10(b), 11, 15(b)) are carried on 2.8, 2.9, 2.10(b), 3.11(c) and 4.15(b).
  3.11(c′), 4.15(b′) and 4.15(c′) stand beside the filed clauses, which stay targets. The remarks of
  filed §15 on where the library applies its own assembly, and some formulas of the comparison in
  filed §16 (points 5, 8, 9 and R5), are given in words; they are comparison text, not targets.

Source independence: 12 passages compared with 2 sources, none shared beyond the hypotheses of Lemma 3.130 in the comparison of 2.10 (longest run 8 words, forced by the statement); largest share OAI26lib, 30 of 43 locator groups; contents compared with OAI26lib: the sections of Layers 1–4 group the files of `Sharp/Protocols` two or three to a section in their import order, an order the `*Needs:*` chain 1.1 → 1.5 → 2.6 → 2.7 → 2.9 → 2.10 → 3.11 → 3.12 → 3.13 → 3.14 → 4.15 forces; against OAI26RHE §3.6 (3.6.9–3.6.17): independent.

Research link: the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as read here. No refereed publication states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries the coarse step, the cut and the propagation theorem (read at commit 25d68c0); the field, number theory, passes on its own.

## Not verifiable

- The T2 routes of 0.2(d) separation, 0.14(c)–(d), 1.2(b), 1.4, 1.5(d), 2.6(c), 3.13(b) and 3.14(c)
  are outlines of the library's steps; their statements were checked for consistency with the
  sections that use them, not re-derived, and the library was read as text, not built.
- The width lemma of 0.12(c) (constant `100`, bound `Y/z²`): the library's `Sharp/LP/Exchange.lean`
  was opened for `w`, `margin` and the exchange inequality, which agree; the width lemma itself is in
  `Sharp/LP/Seed.lean` (C03), which was not among the texts available, so its constants were not
  compared. At `n = 2` they are confirmed: `Coarse.lean` derives
  `Reach(101Ct, 404Ct)` from it with the coefficients `51X + 50Θ` and `204X + 200Θ`, which are `Y`
  and `Y/z²` for `Y = X + 100z(X + Θ)` at `z = 1/2`.
- The Check of 3.14 "at `K = ℚ` with `r_ℚ = 1`" is conditional on the library's choice of tiling
  (the supplier says only `r_F ≥ 1`, within `1` of the least radius); the arithmetic is right.
- No Lean was elaborated in this pass (read-only).

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- Second plan of Layer 0: the board's accepted design of PressureLawsAndTaggedPacketsPartXI states
  the same fourteen sections (its 1.1–5.14) and lists this roadmap as their consumer; the merge
  order has this roadmap first. Decide which one keeps them.
- Reuse: `Suggested.lean` has the declaration names, field names, binders and statements of
  `lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean` of github.com/openai/math (`shiftH`, `shiftL`
  renamed, docstrings rewritten). The filed text reports Apache-2.0; the licence file was not opened
  here.
- Both sources are machine-written and unrefereed; "proved in the formal library" was checked by
  reading statements and proof terms, not by building.
- `P(1/2)`, a prime count of Riemann-hypothesis strength, is a conclusion of 2.10(c) and 4.15(b)
  under destruction and the other interfaces, whose instances no roadmap on main or open states.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2308123dfd8f6fa2d5709a61b047ba503ff63d26", "job": "RT-PressureLawsAndTaggedPacketsPartXII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
