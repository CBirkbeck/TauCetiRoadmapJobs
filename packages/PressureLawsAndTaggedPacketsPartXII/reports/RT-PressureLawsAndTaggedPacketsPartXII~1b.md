<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43939#issuecomment-7996545298 -->
Red team round 1 pass b (claude) of 2308123

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources, none shared beyond lists of hypotheses (longest run 8 words, in the restatement of Lemma 3.130 in 2.10); largest share OAI26lib, cited in 29 of the 30 sections against 2 for OAI26RHE; contents compared with the file list of OAI26lib's `Sharp/Protocols` and with OAI26RHE 3.6.9–3.6.17: independent (each section gathers one to nine files in the order the Needs lines force; the manuscript's induction on the order and its oscillators have no section).

**Research link:** the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; this rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as I read them. No refereed publication states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed), where I read the programme, the coarse step, the cut and the propagation theorem at commit 25d68c0; the field, analytic number theory, passes on its own.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and one format note, none blocking. I read every line of
`packages/PressureLawsAndTaggedPacketsPartXII/README.md` and `Suggested.lean`, recomputed the
estimates of every section that states one, opened the supplier sections at the heads of their pull
requests, opened fourteen files of the formal library and thirteen places of the manuscript, and
compared the sixteen sections of the filed text. No stated result, Check, route or citation was found
false. Three facts go to the human reviewers: Layer 0 and the accepted design of
PressureLawsAndTaggedPacketsPartXI now both claim the same fourteen sections; `Suggested.lean`
reproduces a file of the formal library almost declaration for declaration; and the two comparison
paragraphs restate two statements of the manuscript closely.

There is no finding (no R remark).

## C01 — The Check of 0.11 calls the cube at `e^w = 10` "of side 5", but 5 is its half-side

A reader who takes "side" as in 0.4(b), where a box of sides `s_σ` is `abs(har_σ(y) − c_σ) ≤ s_σ/2`,
would read the cube as `abs(y) ≤ 2.5`, and then the digit `f(1) = 4` of the same example would lie
outside it. By the Conventions, `Cube(w)` is `abs(har_σ) ≤ e^w/2`, so at `e^w = 10` the cube is
`abs(y) ≤ 5` (side `10`); the values `3`, `4`, the bound `10/18 ≈ 0.556` and the distances `0.4`,
`0.34` of the Check are all correct with that reading (in the Checks of 0.11, line 563). Write "the
cube `abs(y) ≤ 5`" in place of "cube of side `5`".

## N01 — `PR` abbreviates the library folder `Sharp/Protocols` in every route

The Conventions define it (line 102) and it is used consistently, so nothing is wrong; but in this
project the same two letters are the usual short form of "pull request", and a reader who opens a
route first meets `PR/World.lean` without the definition. Would the author consider `SP/` or the
folder's name written out once per section?

## Verified sound

**Counts.** Declarations read: 10 of 10 (`Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`,
`Hard`, `Soft`, `exists_reach_coarse`, `exists_reach_sharp`). Sections read: 30 of 30, with every
lettered clause. Checks recomputed: 31 of 31 (all true, none vacuous; the list is in the table of the
adversarial pass). Locators verified: 13 printed locators of OAI26RHE, 14 files of OAI26lib with the
declarations the README names in them, 17 Mathlib declarations at the pin. Sibling citations checked:
28 rows below, each against the cited roadmap at the head of its open pull request.

**Suggested.lean, declaration by declaration.** The file has no `variable`, `include` or section
binder, so each elaborated type is the declaration as written.

| declaration | context | README statement | values compared | result |
| --- | --- | --- | --- | --- |
| `Pair` | none | Conventions, "Pairs and regions" | two real fields `x`, `d` | same |
| `Region` | none | Conventions | `ℝ → ℝ → Set Pair` | same |
| `Exchange` | none | 0.12(a) | `t ≥ 0`; cost `g(1 + t)`; copy `l.d + k`; `h.d − t + k`; `l.d + t + k` | same, five clauses |
| `AtWidth` | none | 0.12(a) | `u ∈ [0, 1]`, `v ∈ [0, 2]`, exchange for `v ∈ (u, 2]` with slack `Θ log(8/(v − u))`, cost `v − u`; the bound `D` of the high clause is chosen before `u` | same; `v = u` (the junk value `log(8/0)`) is excluded by `Set.Ioc u 2` |
| `Seed` | none | 0.12(a) | eventually in `w`, some `J` | same |
| `Reach` | none | 0.12(a) | frequently in `w` | same; on `R ≡ {(0, 0)}`: `Reach R 0 0` holds, `Reach R x d` fails for `d < 0` |
| `Hard` | none | 0.12(a) | `g ≥ C`; `w′ ≥ w`; `Cg⁴(max(0, d) + e^(−g) + M⁻¹) + c(g)` | same; `M⁻¹` at `M = 0` is excluded by `M ≥ e^(t/10)` and `M ≥ 1` in the two theorems |
| `Soft` | none | 0.12(a) | `g ≥ C`, every `W`; `0 ≤ t ≤ h.d + e^(−g)`; `Cg`; `e^(−g)(1 + t)`; `Cpg` | same, seven clauses |
| `exists_reach_coarse` | `{C} (hC : 1 ≤ C)` | 0.12(b) coarse | `∃ D ≥ 1`, eventually in `t`, `M ≥ e^(t/10)`, `0 ≤ X ≤ Ct`, `1 ≤ Θ ≤ Ct`, charge `C(t + g)`, conclusion `(Dt, e^(−10t))`; `D` is chosen before `t`, `M`, `R`, `X`, `Θ` | same quantifier order as the README and as the library's `Solution.coarse` |
| `exists_reach_sharp` | `{C} (hC : 1 ≤ C)` | 0.12(b) sharp | `∃ D ≥ 1`, then `M ≥ 1`, `0 < p ≤ 1`, `X ≥ 0`, `Θ ≥ 1`, no charge, `g ≥ 1`, conclusion `(X + D(p log(3/p) + g⁶/M), e^(−g))`; at `p = 1`, `p log(3/p) = log 3 ≈ 1.0986 > 0` | same as the README and as `Solution.sharp`; `D` does not depend on `Θ`, `X`, `M`, `p` in all three |

Headline theorems of the README: the programme (0.12(b)), the coarse step (2.10(b)) with its
consequence (2.10(c)), the cut (3.11(c), (c′)), the payload and the packets (3.13(d), 3.14(e)), the
propagation theorem (4.15(b), (b′), (c′)). The first is stated; each of the others mentions setups,
desks, batches or an interface of PressureLawsAndTaggedPackets, which neither pinned library has (I
grepped both for the declared names and for `Exchange`, `Reach`, `Seed` as objects: only unrelated
cluster-algebra and exchangeability declarations), and the module docstring names each with what it
lacks. No declaration is padding: none follows from one library lemma, restates a definition or
mirrors a Check. No `set_option`, no sorry'd data, no `lemma`, no `example`, no line over 100
characters, one Mathlib import.

**The adversarial pass.** Values computed on each side.

| statement | instances tried | values | result | change |
| --- | --- | --- | --- | --- |
| 0.1(d) and its Check | `b = (1, 2)`, `s → 3/2`; general `y = b_b/a_b ∈ (1, 2]` | `log(3/2) + log(4/3) = 0.6931 = log 2`; `1/3 + 1/6 = 1/2`; `ℓ_l ≥ (b − a)/(a + b) ≥ ℓ_b/3`, `ℓ_r > (b − a)/(2b) ≥ ℓ_b/4`; `2b/3 < (a + b)/2` iff `b < 3a` | holds (with room in the constant 16) | none |
| 0.4(b), chest | `ℚ`, `e^w = 100`; general | covolume in Hartley coordinates `2^(r₂)·2^(−r₂)abs(d_K)^(1/2)`; `(e^w − 2r)(1 + 4r/e^w) = e^w + 2r − 8r²/e^w ≥ e^w` iff `4r ≤ e^w`; `101` integers, `log 1.01 = 0.00995`; variant `201`, `0.698` | holds; the nonemptiness hypothesis guards `log 0` | none |
| 0.8(a) Ruzsa | Shannon model, independent `X`, `Y`, `Z` | `H(Y) + H(X + Z) ≤ H(X + Y, X + Z) = H(X + Y, Z − Y) ≤ H(X + Y) + H(Z − Y)` | sign of `−Y` correct | none |
| 0.9 payout | both alternatives of the free clause | losses sum `M + Σv_i − (e₀e_y − Δ) ≤ Δ + E`; `(D − q)Δ ≤ D·loss₀ + Σ(D − p_i)loss_i`; `Σp_i loss_i ≤ qΔ + DE` | holds | none |
| 0.10(a) and Checks | `((1, 1.5), 1, 1, 1)`, `((1, 1.5), 3, 4, 1)` against Scale and Fit of the supplier | `p = 1/3`, `q = 1/4`; `0.405 ≤ 0.667 ≤ 1.622`; Fit: `1/2 ≤ 1`, `1.5 ≤ 2`, `1.5 ≤ 1.7`; `cost_t = (a/L)(h − (mμ_b/(L n_K))e)`; fuel lower bound uses `m ≤ L`, `ℓ_b ≤ log 1.7` | holds | none |
| 0.10(b) flight | from the payout | `cost(z) + Σcredit ≤ cost(x) + C + (q′ − q_t)Δ + DE + sp(Δ + E) + ε` | holds | none |
| 0.11(a), (b) and Check | `ℚ`, `n = 10`, `k = 2`, `f = (3, 4)` | error `(e^w/2)Σ_(s≥1) n^(−s) = e^w/(2(n − 1))`; `log n ≤ w − v + 4r/e^v + 2e^(v−w)`; `(w + 1)/k < e^(v−w)`; `0.4`, `0.34 ≤ 0.556` | holds | C01 (wording) |
| 0.12(c) exchange inequality | the four clauses summed with weights `1`, `s`, `s`, `(1 − z)s` | deficit terms `s·h.d + (2 − z)s·l.d − zst + (3 − z)sk`; constants `(3 − z)s` on both sides; `wd(2s) − wd(s) = 3Θs log(8/(zs)) + 3Θs(4 − 2 log 2) ≥ zs + 3sΘ log(8/(zs))`; `(1 − z)(2 − z) + z(1 − z) = 2(1 − z)` | holds | none |
| 0.12 Checks | `R ≡ {(0, 0)}`; `A = {(0, 0), (1, −1)}` | Seed, Hard, Soft hold with `t = 0`; `B_A(s) = min(s, 1)` | true, not vacuous | none |
| 0.12(b) coarse route | `C = 1` | `Y = X + 50(X + Θ) ≤ 101Ct`, `4Y ≤ 404Ct`; steps at `C`, `t^(1/4)`, `10t` (the library takes `y⁴ = t`) | as the library, `122C + 406C⁶` | none |
| 0.13(a), (b) and Check | `(1, 3/2)`, `ℚ(i)` | `feeG − wt·μ(vol − ℓ) = target` (terms `R/2`, `log 2π` cancel); `a·100/a_b ≤ 200`, `5p ≤ 10`; deficit `g + 1 − 1.419 + 5e^(−g) ≤ g + 2`; `0.3183 ≤ 0.3498`; `0.0988 ≤ 1.580` | holds | none |
| 0.13(c) floor | first clause of Caps | `deficit ≥ −Te^(−w)/L`; zero batch: cost `0`, deficit `fuel(w) ≤ w/L` | holds | none |
| 0.14(a), (b), (e) and Checks | `p = 1/3`, `r = 1/30000` | Fit of `wing_k(u)`: `1.5002a ≤ 1.7·0.9998a`; `p(wing_k(1)) = 0.3333815 ≤ 0.3336`; `10p log(3/p) = 7.324 ≤ 30`; seed cost `(p + 16r)·4 log(3/p) + 210(p/3)^10 ≤ 10p log(3/p)`; delay `≤ lag·log(8/(v − u))` since `log 4 > 1` | holds | none |
| 0.14(c) against SeedGate | inner band `t`, outer `s` | `a_s + εa ≤ a_t`, `b_t + εa ≤ b_s`; depths `10 − p_s`, `10`; level `10 − q_s − ε`; cube `Lv + LD log(2L/ε)` | matches the supplier's clause by clause | none |
| 1.1(d), 1.2(a), (b) and Checks | `ℚ(i)`, `(1, 3/2)`, `w = 0` | `price ≤ C(1 − a_i/b_i) ≤ C/2`; both sides of the `feeG` identity `0.388721`; postage `2·wt_F·[F : K]·d₀ = 2d₀/n_K = ρ₀` | holds | none |
| 1.2(d) | `m = 0`, `1` in the second clause of Caps | `vol + 3·error − mℓ ≤ shelf + (1 − m)ℓ` | holds | none |
| 1.3(d) | the three tallies | `e_x ≥ #N(size + Σ(shelf − 9·error))`; ticket term `2·fee·size/(n_K L) = ω·cap` | holds | none |
| 1.5(b), (c) | coarse margin, withdrawal | `Σref_i ≤ DL(g + log L)·C(R/2 + 10)/L = prem·(g + log L)`; `ε ≤ spread` since `fee > 0` | holds | none |
| 2.6(b), (c) | `g = L = 1` | `1.3679 ≤ 1.4447`; `charge(η) + ε + … = Φ(Δ) + η` | holds | none |
| 2.7(a), (c), (d) | hard and soft mode | soft `110Cε + 102ε + 4εΔ + 30ε²`; hard `(210C + 2 + 100Cτ²)ε + (11C + 10Cτ²)Δ ≤ 312Cτ²ε + 21Cτ²Δ`; hard step `h′.d ≤ 14ε`, `Δ ≤ d + 3ε + 3τ/L`; soft step gap `v_out ≤ w − 6LCτ + 1 ≤ w − g`, `h′.d ≤ 8Cτ + 13ε`, increment `q_t(10Cτ + 18ε) ≤ 60Cp′τ` | holds | none |
| 2.8 | steps (1), (2), (4) | positive part `≤ 5.5n_K`, negative `≤ n_K(R/2 + B) + 0.7`; `uₕ = a·n_K·uₑ`; `#I·ε/B ≤ ε` | holds; bands meet Calibrated's conditions by Good | none |
| 2.10(a), (b) and Checks | `t = 10`, `22` | `L·drift ≤ e^(−3t)`; `excess = (L/a)cost ≤ L²e^(−t)Ct`; `log(3L/r) ≤ 1.1 + 5t ≤ 6t`; `prem(2g + t) ≤ A(t + g)`; `3n_K Le^(−10t) ≤ 3e^(−8t) ≤ e^(−t)`; `6634 ≤ 8192 < 10648 ≤ 16384 ≤ 119748` | holds | none |
| 3.11 route | `p ≤ 1/3`, `e^w ≥ 4e` | `r(8R + 16(w + 1)) ≤ p`; deficit `e^(−g) + 2e^(−g) + 4r ≤ 4e^(−g)`; `c(C) = s(C) + 11` | holds | none |
| 3.12(a), (b), (d) and Checks | `m = 3`, `8` | `h = (L/a)(cost + q·e_t)`; `log(3/p) ≤ log 48 + log(2/ℓ) ≤ 6.6 log(2/ℓ)`; `8⁶·64 + 13 = 16777229`; `80 ≤ e^(7g)`; `load = 2.502355` | holds | none |
| 3.13(a), (b), (d) and Check | `1 + i` in `ℚ(i)` | `abs(har) ≤ √2·abs(σ)`; `e^(2 − 12g) ≤ e^(−g)/20`; loss `mℓ + n_K me^(−g)(0.1 + 0.05 + 4e^(−11))`; halves: `−m e^(−g)/2 − n_K m e^(−g)/2 ≥ −n_K m e^(−g)` | holds | none |
| 3.14(a), (d), (e) and Checks | `ℚ`, `n_K = 2` | `k = j⁻¹ ∘ ι`, `j ∘ k = ι`; `2λ + C log(2/ℓ) ≤ (C + 4λ)log(2/ℓ)`; `4129`; `2e^(−4) = 0.0366` | holds | none |
| 4.15(a), (b), (b′), (c′) and Checks | `ℚ(i)`, `ℚ(√−2)`, `ℚ(√2)` | `R_(K₀) = log 4/2 = log 2`; Engines of the supplier asks `K` Galois and totally complex, which `K₀`, `K` and `F` are | holds | none |

**Sources.** OAI26RHE at its printed numbers: Theorem 3.24 (p. 122; band length at most `.61`, order
`m ≥ 1`, `0 < ε ≤ 1`; OAI26RHE line 6194), §3.6 (p. 242), 3.6.9 and Definition 3.127 (p. 261),
Definition 3.128 (p. 262), Lemma 3.130 (p. 264; `t³ ≤ m ≤ 2e^(t/2)`, `ma = e^t`, `0 < θ < e^(−5t)`,
`aX ≤ Cmt`; line 13464), 3.6.11 (p. 266), 3.6.12 (p. 273), Definition 3.137 (p. 274), Lemma 3.138
(p. 276), 3.6.14 (p. 278), 3.6.15 (p. 280), 3.6.16 (p. 282), 3.6.17 (p. 284), §3.8 (p. 287): all at
the pages the README gives. OAI26lib, opened at the commit of `sources.toml`: `Sharp/LP.lean`
(`Pair` to `Solution`), `Sharp/LP/Solution.lean` (`solution`, `D = 16 + 20CA`, `G = 2A log(3/p)`),
`Sharp/LP/Coarse.lean` (`factor`, `main`, `Reach(101Ct, 404Ct)`), `Sharp/Protocols/Coarse.lean`
(`Studio`, `reach_coarse` with `A ≥ 10000C`, `100(D + R_K + 20)`, `2·premium`; `coarse`;
`calibrate`), `Cut.lean` (`Cut`, `stretch`, `cutRate = stretch + 11`, the three-term minimum for
`r`), `Propagate.lean` (`k = paint(cutRate) + 1`, `D = k + 8·lint + k·lint⁶`), `Load.lean`,
`Shift.lean` (`descend`, the constant `3e^(v−w)`), `Fold.lean`, `Sink.lean`, `Flying.lean`,
`IField.lean`, `Sharp/Flowering.lean` (`Propagate`), and the consumers
`EllipticRank/Ambient/Fees.lean` (`max(D·10⁸, 10¹²)`), `Score.lean`, `Toll.lean`,
`Frost/Swatch.lean`, `BSD/RADCOM/C02/Market/Sources.lean` (`cut.payload`). Each agrees with the README
section that cites it. The general forms 3.11(c′), 4.15(b′) and 4.15(c′) are not in the library; the
library's proofs use total complexity only through `calibrate` and `Engines`, as the README's routes
say.

**Mathlib at the pin.** All seventeen names of the supplier contracts exist with the statements the
README gives them, among them `NumberField.isTotallyComplex_of_algebra`,
`Polynomial.SplittingField.instNormal`, `AlgHom.bijective` (a finite-dimensional simple ring),
`exists_nat_pow_near` (`1 ≤ x`, `1 < y`), `Real.one_sub_inv_le_log_of_pos`,
`Chebyshev.tendsto_theta_div_atTop`.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10 and 2.1 | yes | yes for §§1.9, 1.10, 2.1; §§1.3–1.5 by heading | PowerTag passes to bands inside `b` (strict), so to every `c ⊆ b`; the tag rule for `K` Galois |
| 0.2 | PressureLawsAndTaggedPackets §§1.3–1.9, 2.2, 2.3 and 2.9 | yes | yes for §§1.7–1.9, 2.3, 2.9; §§1.3–1.6, 2.2 by heading | kernel clause with `r ≥ 0`, block, merge, Upgrade |
| 0.3 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5 and 2.6 | yes | yes | harvest: `wt·mμ_b·H ≤ ht` for a Galois field mapped into the setup's |
| 0.4 | PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5 and 2.12 | yes | yes | `ent ≤ rangeLog`; tiling of volume `abs(d_F)^(1/2)` in the ball of radius `r_F ≥ 1` |
| 0.5 | PressureLawsAndTaggedPackets §§1.8 and 2.3 | yes | yes | stamped kernel budget |
| 0.6 | PressureLawsAndTaggedPackets §§2.3 and 2.9 | yes | yes | |
| 0.7 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | yes | yes | sensor clause, loss at most `ℓ_b` |
| 0.8 | PressureLawsAndTaggedPackets §§1.7, 2.3 and 2.9 | yes | yes | contexts, Free |
| 0.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.6 and 2.9 | yes | yes | Scale (`m ≤ L ≤ 2m`, `L` dyadic), Fit (`b ≤ 1.7a_b`), `rate` |
| 0.11 | PressureLawsAndTaggedPackets §2.12 | yes | yes | `r_F` |
| 0.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.6, 2.8 and 2.11 | yes | yes | edge, target, Gaussian (`B + g ≤ w`, `span`), cube clause of Caps |
| 0.14 | PressureLawsAndTaggedPackets §§2.8, 2.9 and 2.11 | yes | yes | SeedGate, clause by clause |
| 1.1 | PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8 and 2.10 | yes | yes | Good: every clause the route of (d) uses |
| 1.2 | PressureLawsAndTaggedPackets §§2.3, 2.5 and 2.11 | yes | yes | both clauses of Caps |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8 and 2.10 | yes | yes | alphabet bounds, entropy and ticket bound of the coupon desk |
| 1.4 | PressureLawsAndTaggedPackets §2.10 | yes | yes | Works: upgrade cost, cubes `v_out`, `v_in`, free read, vanishing clause |
| 1.5 | PressureLawsAndTaggedPackets §§2.3, 2.6 and 2.10 | yes | yes | `#I ≤ DL(g + log L)` in hard mode |
| 2.7 | PressureLawsAndTaggedPackets §§2.10 and 2.11 | yes | yes | `fee ≤ e^(−g)`, `fee ≤ Cg²` |
| 2.8 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Calibrated at `m = 1` |
| 2.9 | PressureLawsAndTaggedPackets §§2.10 and 2.11 | yes | yes | Gates: `B ≥ 1`, every `T`, `v ≤ v_d ≤ v + 1` |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.10 and 2.11 | yes | yes | Coarse: same four constants |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes | yes | `P(σ)`, one constant on `[1, ∞)` |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | yes | yes | `discFactor` |
| 3.14 | PressureLawsAndTaggedPackets §2.12 | yes | yes | both clauses of Packets; the second asks `w ≥ 0` and `B ⊆ ℤ` |
| 4.15 | PressureLawsAndTaggedPackets §§2.10, 2.11 and 2.12 | yes | yes | Engines; destruction's elimination clause |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPackets §2.12 | yes | yes | comparison only |

Named in prose and checked: PressureLawsAndTaggedPackets §2.13 (caps from the pressure laws and
rebates, `K` Galois) and §5.8 (destruction under WAPI from the pressure laws, harvest and rebates; its
route passes through its 5.2, 5.4–5.7 and 3.8). RankAndOrderOfVanishing is a supplier (§4.1) and is
named among the end goals; it cites no section of this roadmap, so there is no cycle.

**Needs lines.** Every section has one (30 of 30); for each I listed the sections its statement and
route use and found each on the line. Every list of another roadmap's sections carries the plural
sign after the roadmap's full name.

**Dependency check.**

```
depcheck: 91 roadmaps, 399 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against 6dad4c3fe763 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership and duplication.** Searched by object in the roadmaps on main, the open pull requests and
the pinned libraries: the seed law at one width, the two-objective programme, perturbation plans,
Hartley boxes, the radix register: no owner but this family. The one other text that states the
objects of Layer 0 is the accepted design of PressureLawsAndTaggedPacketsPartXI among the board's
packages; that roadmap is later in the merge order, so by the rule on later roadmaps the notions stand
here (see the first bullet for the human reviewers). I compared thirty constants of Layer 0 with that
design (`p/10000`, `3D + R_K + 20`, `10p log(3/p)`, `210`, `D log(2L/ε)`, `log(8/(zs)) + 4`,
`R_K + 30`, `e^w/(2(n − 1))`, and so on): the two copies agree. The package adds no unit to another
roadmap, and the pull request changes nothing outside the package folder.

**Policy.** No gap token, no contract left to a supplier, no pull-request number, no process narrative,
no machine path, no line number of a source or of a library file in the README or the Lean file.

**Supplier gaps of the design.** The three planned statements (the working layer, the consequences of
the flow laws with the lattice counts, the Ruzsa inequality) are each written as sections of this
roadmap (0.1–0.14; 0.2(e) and 0.4(b); 0.8(a)), and the README says where each belongs.

Filed text: 16 sections compared; departures: none. Sections 1–16 of the filed text, board issue
40999, stand at 1.1–1.5, 2.6–2.10, 3.11–3.14 and 4.15–4.16 with their hypotheses, constants and
statuses; the filed citations of the eleventh part are the sections of Layer 0. Two things are
shortened and are not statements of the roadmap: the closing paragraph of filed section 15 on where
the formal library applies the theorem (the hosts, the constant asked of the packets, the assembly of
six goals that no file of the rank proof applies) keeps its files and its constant and drops the
rest; and filed section 16 keeps its thirteen differences and five differences of route with fewer
formulas of the manuscript.

## Not verifiable

- The proofs of the formal library: I read statements and the terms that fix the constants; nothing
  was built, and "proved in the formal library" rests on the library's text.
- PressureLawsAndTaggedPackets §§1.3–1.6 and 2.2 (signal models, ghost components, worlds, tests,
  Probing): the headings exist at the head of that pull request; I did not set their statements beside
  the routes of 0.1(a), (c) and 0.2(d) that use them.
- The library files of Layers 0 and 1 that I did not open (among them `Bid.lean`, `Swap.lean`,
  `Seeder.lean`, `SeedExchange.lean`, `Plan.lean`, `Trial.lean`, `Finance.lean`, `MarginSharp.lean`,
  `Perturb.lean`): for these I checked the README's statements by recomputing them from the supplier's
  definitions, not against the declarations.
- The estimates (S), (H), (O) of the manuscript's 3.6.12 and the increments of Lemma 3.138 that 4.16
  compares: I confirmed the places, not the formulas.
- The text of the pull request's description.

## Source issues

- **Gap** in OAI26lib at `Sharp/LP.lean`, the comment headed "Intended proof of Solution", part "Coarse": the source says the middle hard step is taken at twenty times the logarithm of `t`; it should be the fourth root of `t`, as `Sharp/LP/Coarse.lean` proves it; affects nothing.

Source independence: 19 passages compared with 2 sources, none shared beyond lists of hypotheses (longest run 8 words, in the restatement of Lemma 3.130 in 2.10); largest share OAI26lib, cited in 29 of the 30 sections against 2 for OAI26RHE; contents compared with the file list of OAI26lib's `Sharp/Protocols` and with OAI26RHE 3.6.9–3.6.17: independent (each section gathers one to nine files in the order the Needs lines force; the manuscript's induction on the order and its oscillators have no section).

Research link: the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; this rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as I read them. No refereed publication states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed), where I read the programme, the coarse step, the cut and the propagation theorem at commit 25d68c0; the field, analytic number theory, passes on its own.

## For the human reviewers

- Two owners. Layer 0 (0.1–0.14) and the accepted design of PressureLawsAndTaggedPacketsPartXI on the board (its 1.1–5.14) state the same objects, and each text says it owns them; the merge order lists this roadmap first, the mathematics runs the other way.
- Licence. `Suggested.lean` agrees with `lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean` of github.com/openai/math in declaration names, binder names, field names and statements (one field renamed); the repository's licence is Apache-2.0.
- Wording. The restatements of Lemma 3.130 (2.10, "Comparison with the manuscript") and of Theorem 3.24 (4.16) follow the manuscript's statements clause by clause, as comparisons of hypotheses; longest shared run 8 words (OAI26RHE lines 13464 and 6194).
- The supplier at the head of its pull request says a planned third part would prove the coarse input and the packet estimates (its Downstream consumers); this roadmap proves them. That sentence of the supplier is out of date.
- Both sources are machine-written and unrefereed; the second conclusion of 4.15(b) is a prime count of Riemann-hypothesis strength, conditional on destruction and the other interfaces.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2308123dfd8f6fa2d5709a61b047ba503ff63d26", "job": "RT-PressureLawsAndTaggedPacketsPartXII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
