# Review of PressureLawsAndTaggedPacketsPartXII (pull request #8367 at 496b84b)
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The mathematics checked is correct and agrees with the formal library and the manuscript at the cited locators: 15 sampled sections, the four headline theorems and every Check in them, recomputed. Of the previous review's three remarks, the small correction and the format note are repaired; the ownership finding is deferred (its repair lies in the PressureLawsAndTaggedPacketsPartXI pull request) and is not counted. Left for a human: the Lean definitions reproduce a file of the openai/math library (Apache-2.0).

**Earlier findings.**

- R01 — not repaired: deferred (D01)
- C01 — repaired. The description now says "Layer 0 (0.1–0.14) states the working calculus", gives its subject as that of PressureLawsAndTaggedPacketsPartXI, and sorts the roadmaps the README names into those sharing Layer 0's subject, those proving the inputs, and the two consumers.
- N01 — repaired. 3.13 (line 1337) now reads "*Needs:* §§0.1, 0.3, 0.4, 0.10, 3.11 and 3.12", and the Dependencies paragraph of Layer 3 agrees. The same commit makes 4.15(b) cite 3.12(a) for the paint constant and adds 3.12 to the Needs line of 4.15, which the route of 4.15(b) does use.

## Verified sound

| statement | instances tried | values computed (one side) | values computed (other side) | result | change |
|---|---|---|---|---|---|
| 0.1 power tags, overlap | Overlap, Tags files of OAI26lib | `Overlap.tag`, `Overlap.batch`, `split_band`; PowerTag `carry`, `narrow`, `const`, `add`, `sub`, `mul_const`, `sum`, `map`, `one_iff` | README (a)–(d) clause by clause; PowerTag as in PressureLawsAndTaggedPackets §1.9 | match | none |
| 0.6 receipts, refundable mail | Parcel.lean, Ticketed.lean | `Receipt.cap`: income ≤ H(mail); `zero`; `comp`; `assemble` (jointly injective post) | README (a), (b): same hypotheses; `full_signal`, `equip`, `cold_cap` | match | none |
| 0.7 joint caps, docking, landing | Dock and Land files | `joint_cap`, `dock`, `land` with δ = ε/(#T + 1) | README: same δ, same sensor clause; (#T + 1)δ = ε exactly | match | none |
| 0.8 Ruzsa form, rigs, swaps | Ruzsa, Rig, Swap files | `join`, `combine`, `ruzsa`, `dom_left`, `via_add`, `via_right`; `Swap` has field `inj` | README's "batch" hypothesis is that injectivity; `mail_cap`, `total`, `expense`, `paid`, `warm` | match | none |
| 0.10 wings | ((1,1.5),1,1,1); ((1,1.5),3,4,1); 10⁵ random wings | p = q = 1/3, ℓ = 0.4055, 2p = 0.6667, 4ℓ = 1.622; price bounds hold on all samples | bad batch: (1/4)(0 − 3·(1/12)·5) = −0.3125, excluded by Grading | Checks true; `cost_eq`, `Fly.descend`, `clip`, `stain` match | none |
| 0.14 kites, seeds | kite at wing(1); 10⁵ random kites | p(wing 1) = 0.333381 ≤ 0.333600; increase 8r(v − u); starting ≤ R + 30 on all samples | library: `increase`, `bounds` p + 16r, lag = (3D + R + 20)·log(3L/r) | match; `Kite.seed` hypotheses as README (c) | none |
| 1.1 plans, feeG identity | ℚ(i), b = (1, 3/2), w = 0; 10⁵ random | LHS 0.388721 | RHS 0.388721; without −R/2: 0.504246 | identity holds numerically and symbolically | none |
| 1.2 parcels, addresses, room | ℚ(i), one owner; ℚ | Σ_σ f(owner σ) = 2f(j); u_h·ρ₀ = (a/L)(2/n)(fee/a) = u_e·ω | ℚ: one embedding, no fibre of two; `postage_eq`, `refund`, `eventually_comfortable` | true; match | none |
| 2.7 tuning | soft and hard bounds | 20e^(−2τ) ≤ e^(−τ) iff τ ≥ log 20 = 2.9957; soft (110C + 132)ε, 242 ≤ 1000 | hard 312Cτ²ε + 21Cτ²Δ ≤ 500Cτ²(Δ + ε); 1500Cτ³ ≤ Aτ⁴ | arithmetic holds; `Tune`, `Safe` match | none |
| 2.8 margin from calibration | extremes of shelf − n·wall | ≥ −n(R/2 + B) − 0.69; ≤ 4.5n | bound n(R/2 + B + 6); (1 + log 2π)/2 = 1.418939 | holds; `distance`, `rent`, `sharp` match | none |
| 2.9 plans of a kite | `Kite.plans`, `hard`, `soft` | hypotheses: Gates with the perturbation clause, Tune, Comfortable | README (a)–(c): same, with 2.7's constants | match | none |
| 2.10 coarse step | t = 10, 22; m = 2¹³, 2¹⁴ | r = e^(−40) = 4.25·10^(−18); log(3L/r) ≤ 51.1 ≤ 60; 3nLe^(−10t) ≤ e^(−t) | e^8.8 = 6634, 2e^11 = 119748; 8192 < 22³ = 10648; factor 122C + 406C⁶ | true; Coarse as in PressureLawsAndTaggedPackets §2.11 | none |
| 3.12 load, masks | m = 3, 8; load at ℚ; 2·10⁵ random (p, ℓ) | load = 1.059660 + 1.442695 = 2.502355; 8⁶·64 + 13 = 16777229 < 10⁸ | log(3/p) ≤ 10 log(2/ℓ) on all samples; `paint` = 10⁸D | true; `Mask`, `Cut.mask` match | none |
| 3.13 dye, payload | route of (d) | dye loss ≤ mℓ + n·m·e^(−g)/4; m(μ_l + μ_r)X ≤ mμ_b(X + 1) | ≤ mμ_b·load by 3.12(a); `Small.cubic`, `Mask.copy`, `Cut.payload` | holds; match | none |
| 4.16 comparison | Theorem 3.24, Lemma 3.130, 3.6.12, Lemma 3.138 | OAI26RHE lines 6194, 13464: hypotheses and ranges as the README describes | lines 13981–14016, 14097: (S), (H), (O) and the induction as described | descriptions agree | none |
| headline: coarse step 2.10(b) | `Studio.coarse` | WAPI, Galois K, Laws, Harvest, Gaussian, Destruction; Studio = C ≥ 1 ∧ Gates | README 2.10(b): same hypotheses, same Studio | match | none |
| headline: cut 3.11(c) | `Cut`, `cut`; p = 1/3 | cutRate = stretch + 11; 3e^(−g) + 4r ≤ 4e^(−g); p·log(3/p) = 0.7324 ≥ p | README c(C) = s(C) + 11; cost ≤ pR/2 + (s + 11)(…) | match | none |
| headline: propagation 4.15(b) | `propagate`; ℚ(i), ℚ(√−2), ℚ(√2) | D = k + 8λ + kλ⁶, k = paint(cutRate) + 1, λ = 2(n + R + r); λ_ℚ = 4 gives D ≥ 4129 | README: same D, depending on C only; ℚ(√−2) under (b′) only; ℚ(√2) excluded | match | none |
| headline: programme (`exists_reach_coarse`, `exists_reach_sharp`) | LP.lean `Solution`, `Coarse.main`; one-tactic probe; R0 = {(0,0)}, R1 = {(0,1)} | coarse D = 122C + 406C⁶; sharp D = 16 + 20CA; no tactic of the probe closes either | 0.12(c): 101Ct, 404Ct; R1 has deficit 1 > 1/2, not reached | match the library; not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10, 2.1 | yes (#7656 head) | yes: cut law, ghosts, tags, PowerTag on inner bands, batches, tag rule | |
| 0.2 | PressureLawsAndTaggedPackets §§1.3–1.9, 2.2, 2.3, 2.9 | yes | yes: flow laws, Probing, Grading's kernel and block, Upgrade | |
| 0.3 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5, 2.6 | yes | yes: harvest has the clause for Galois L → K | |
| 0.4 | PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5, 2.12 | yes | yes: `ent ≤ rangeLog`, tiling radius with covolume | |
| 0.5 | PressureLawsAndTaggedPackets §§1.8, 2.3, 2.5 | yes | yes | |
| 0.6 | PressureLawsAndTaggedPackets §§2.3, 2.5, 2.9 | yes | yes | |
| 0.7 | PressureLawsAndTaggedPackets §§2.1, 2.5 | yes | yes: sensor clause, loss `e_x − e_y ≤ ℓ_b` | |
| 0.8 | PressureLawsAndTaggedPackets §§1.7, 2.3, 2.5, 2.9 | yes | yes: Free in 2.9 | |
| 0.9 | PressureLawsAndTaggedPackets §§2.5, 2.9 | yes | yes | |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5, 2.6, 2.9 | yes | yes: Scale, Fit, rate | |
| 0.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.12 | yes | yes | |
| 0.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.8, 2.11 | yes | yes: edge, target, vol, feeG, Caps | |
| 0.14 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.9, 2.11 | yes | yes: SeedGate clauses match 0.14(c) | |
| 1.1 | PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8, 2.10 | yes | yes: design, Good | |
| 1.2 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5, 2.11 | yes | yes: Caps clause 2 | |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8, 2.10 | yes | yes: Gaussian, alphabets | |
| 1.4 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10 | yes | yes: Works | |
| 1.5 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5, 2.6, 2.9, 2.10 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §§2.1, 2.5 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10, 2.11 | yes | yes | |
| 2.8 | PressureLawsAndTaggedPackets §2.11 | yes | yes: Calibrated at m = 1 | |
| 2.9 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11 | yes | yes: Gates with perturbation clause | |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.8, 2.10, 2.11 | yes | yes: Coarse, Destruction | |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes (#7620 head) | yes: `P(σ)` | |
| 3.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPackets §§1.10, 2.5, 2.12 | yes | yes: discFactor | |
| 3.13 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5 | yes | yes | |
| 3.14 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.12 | yes | yes: both clauses of Packets | |
| 4.15 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11, 2.12 | yes | yes: Engines, Packets | |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPackets §2.12 | yes | yes | |

- Source locators checked against the text: OAI26RHE 15 (Theorem 3.24 p. 122, line 6194; §3.6 p. 242, line 12386; 3.6.9 and Definition 3.127 p. 261; Definition 3.128 p. 262; Lemma 3.130 p. 264, line 13464; 3.6.11 p. 266; 3.6.12 p. 273, line 13981; Definition 3.137 p. 274; Lemma 3.138 p. 276, line 14097; 3.6.14–3.6.17 pp. 278–284; §3.8 p. 287). OAI26lib: 42 files at commit 25d68c0 with the declarations each sampled section names; no `sorry` or `axiom` in any of them.
- Mathlib at the pin: 19 cited declarations `#check`ed (among them `NumberField.isTotallyComplex_of_algebra`, `AlgHom.bijective`, `Polynomial.SplittingField.instNormal`, `Algebra.IsSeparable.of_integral`, `Chebyshev.tendsto_theta_div_atTop`, `exists_nat_pow_near`); each says what the README says.
- Cross-roadmap citations resolved: 31 rows above, at the heads of the PressureLawsAndTaggedPackets (4300cfd) and RankAndOrderOfVanishing (12317da) pull requests. Every Needs line was compared with its route; none lacks an item.
- Automatic checks: every check passed. Dependency check: "100 roadmaps, 430 edges, 0 problem(s)". Section check: 0 findings. Elaboration of `Suggested.lean`: only the two `sorry` warnings (lines 125, 137). No change outside the folder; the folder holds `README.md`, `Suggested.lean` and `metadata.toml` (`math.NT`, `core = true`).
- Downstream use: 4.15(b), 12 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; F Galois with √−1 → Mathlib `NumberField`, `IsGalois`; scene → §1.1; setup → §1.9; pressure laws → §2.5; harvest → §2.6; Gaussian coupons → §2.8; destruction → §2.11; Engines → §2.10; Packets → §2.12; P(1/2) → RankAndOrderOfVanishing §4.1; route → 4.15(a), 3.11(c), 3.13(d), 3.14(e), 2.10(c). Not statable at the pins, as the module docstring says.
- Downstream use: 2.10(b), 9 clauses: F, S, P → PressureLawsAndTaggedPackets §§1.1, 1.9; K Galois, κ → Mathlib; the five interfaces → §§2.1, 2.5, 2.6, 2.8, 2.11; Studio → 2.10(b) with Gates from §2.10; Coarse(κ) → §2.11. Downstream use: the 0.12 programme, 8 carriers → `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft` in `Suggested.lean`; `Real.exp`, `Real.log` → Mathlib.
- Filed text: 16 sections compared; departures: none. Beyond the filed text (board issue 40999): Layer 0 (the subject of D01), the general forms 3.11(c′), 4.15(b′) and 4.15(c′), the Checks, and the programme in `Suggested.lean`.
- Overlap check: read PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIX, ArithmeticTensorProductFormulaPartVII and ArithmeticTensorProductFormulaPartVIII. Shared: Layer 0 and the 0.12 programme with PressureLawsAndTaggedPacketsPartXI (deferred, D01). PressureLawsAndTaggedPackets is cited, not restated; nothing is shared with the others. Pinned Mathlib and TauCeti have none of the carriers.

Source independence: 11 passages compared with 2 sources (OAI26RHE: Theorem 3.24, Lemma 3.130, the averaging paragraph of 3.6.9, (S), (H), (O) of 3.6.12, Lemma 3.138; OAI26lib: docstrings of Sharp/LP.lean and of the parcel, swap, load, payload, cut, coarse and propagation files). The longest shared run is 8 words, a hypothesis list of Theorem 3.24. The largest share of locators is OAI26lib's, about 91 of 103 in the layers. The layers follow the order that the Needs lines and the filed text force, and each groups several library files. Result: independent.

Research link: the coarse step (2.10(b)) and propagation (4.15(b)) are the formal library's forms of OAI26RHE Lemma 3.130 (p. 264) and of the half-space case of its Theorem 3.24 (p. 122), the packet estimates of that manuscript's proof (OpenAI, 2026, unrefereed). This rests on README 2.10 and 4.16 and on OAI26RHE §3.6, which I read.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, commit 25d68c0), where I opened `solution`, `Studio.coarse`, `Studio.cut` and `propagate`; OAI26RHE, which builds on arithmetic tensor geometry, is unrefereed. Field: number theory. No source author (OpenAI) matches CBirkbeck.

## Not verifiable

- That the library's proofs are closed beyond the 42 files read: openai/math was read as text and not built.
- The T2 routes of the unsampled sections (0.2–0.5, 0.9, 0.11, 1.3–1.5, 2.6, 3.14) below the level of their statements: only statements, Needs lines and Checks were compared.
- The claims about where Parts III, IV, V, VII and X prove the inputs: those roadmaps are not merged; I compared the claims with their filed scopes only.

## Source issues

- none

## Deferred findings

- D01 — stands
- D02 — stands

## For the human reviewers

- Licence: `Suggested.lean`'s `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft` and its two theorems agree in names and statements with openai/math `lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean` (`Solution`), with binders renamed. The manifest records Apache-2.0.
