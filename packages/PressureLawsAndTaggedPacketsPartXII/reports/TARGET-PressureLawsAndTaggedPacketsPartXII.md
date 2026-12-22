# TARGET-PressureLawsAndTaggedPacketsPartXII: triage report

**Verdict:** `part-ii`. **Name:** PressureLawsAndTaggedPacketsPartXII. **Base:** PressureLawsAndTaggedPackets. No references request.

The brief is packages/PressureLawsAndTaggedPacketsPartXII/target.md. It binds the design to G1–G10:
- **G1.** Part I is cited by its README ids at #7656 (table).
- **G2.** Part XI is cited by its filed ids (list for Part XI's triage).
- **G3.** The direction of supply: the parts named only, no unconditional corollary, and the library's import graph.
- **G4.** Two general forms: §15(b′) over any Galois totally complex base field (with §15(c′)), and §11(c′) under Calibrated.
- **G5.** `P` is `P(1/2)`; the qualitative prime number theorem is Mathlib's.
- **G6.** README ids are the filed numbers.
- **G7.** Layer names; §16 is a comparison with no target.
- **G8.** Notation clashes to resolve.
- **G9.** Locators.
- **G10.** Small facts and their owners.

## What I read

- **The filing.** The whole filed text, packages/PressureLawsAndTaggedPacketsPartXII/filed.md (issue #40999): preamble, §§1–16, why it matters, sources, licence.
- **Part I.**
  - Its README and `Suggested.lean` at #7656, read with `roadmaps show`. The pull request head is newer than the board package copy, and I used the head.
  - Sections read: Conventions, 1.9–1.11, 2.1–2.13, 3.8, 5.2–5.8, Downstream consumers, Scope and ownership.
  - The board package's target.md and sources.toml.
- **Part XI's filing** (issue #40995), whole, read with `gh issue view` (read-only): preamble, §§1–14, why it matters, sources. Its body also carries, after the form, an older escaped copy of the same text (RankAndOrderOfVanishing "§5" for the current "§4.1"). Only the current form was used.
- **Sibling briefs and filings.**
  - The briefs of Parts II–VI on the board.
  - The filings of Parts V, VI, VII, VIII, IX and X (issues #40909, #40971, #40973, #40984, #40990, #40992), searched for citations of Part XII.
- **Other board targets.**
  - SimultaneousArithmeticRealization I–V (#41546, #41548–#41551);
  - InterpolationAtRetainedPlaces I, II, V (#41808, #41809, #41812);
  - ObstructionToMixing II (#41707), RestrictionToSynchronizedIntervals I (#42327), SimultaneousFeasibilityOfPrices I (#41540), RestrictionSpacesOfStations I (#41560).
- **RankAndOrderOfVanishing** at #7620 (head 8f1df4a), §4.1.
- **The manuscript and the library** through the sources service (below).
- **Mathlib and Tau Ceti** at the pins.

## Consolidation (step 0)

**Search.**
- I compared the target by object with every open target and design listed in the brief.
- I searched the open board issues for these phrases: "PressureLawsAndTaggedPacketsPartXII", "PL-XII", "Part XII §15", "Packets(P", "Packets(P, D)", "Payload(P", "Cut(P", "propagation theorem", "uniform fees", "RADCOM", "Market/Sources", "Ambient/Fees".
- GitHub search splits phrases, so I fetched every hit outside the family and read the context.

**Inside the family.**
- *Part XI* is the supplier. Its preamble (issue #40995, line 5 of my copy of the body) lists what Part XII takes from it: tags, batches, chests, the ledger, swaps, bids, flights, stains, narrow wings, the kite region with its seed law and fold, §11(b), §13(b), §13(c) and both clauses of §12(b). It says it takes nothing from Part XII.
- Part XI's §§1–14 (lines 17–97) state none of plans, comfort, raw sources, trials, margins, advances, tuning, the coarse step, the cut, masks, payloads, recoding or propagation.
- The library splits the two shared files by declaration:
  - `Sink.lean` gives `Narrow` and `make` to Part XI, and `recover_e` and `Kite.sink` to Part XII;
  - `CoarseShape.lean` gives `Kite.starting_bound` to Part XI, and `Shape` with its lemmas to Part XII.
- *Parts V and X* name Part XII only in their Consumers remarks:
  - Part X: "its §§9–11 through Gates, its §15 through Engines";
  - Part V: "the coarse step of Part XI and the cut of Part XII". This is stale, since the coarse step is now Part XII §10; the brief's R2 notes it.
- *Parts VI–IX* do not mention Part XII.
- *Part IV's brief* lists Part XII as a citer of its §§2–3, 6–9. Those citations are in §15's paragraph on where the inputs are proved, plus §1(c)'s RMS.

**Outside the family.**
- *SimultaneousArithmeticRealization I* (#41546), §17, the uniform fees, is a consumer. Its route applies "PL-XII §15(b) at C" to get `D` and takes `K0 = max(10^8·D, 10^12)`. It uses "PL-XII §15(a)" for the splitting field of `X² + 1`.
- *InterpolationAtRetainedPlaces I–II* (#41808, #41809) take `Packets(P, c)` of Part I as a hypothesis, through SimultaneousArithmeticRealization §17. They are indirect consumers.
- The other hits are unrelated objects with the same words:
  - ObstructionToMixing II's `payload(x) = vol/z^(d+8)` and its masks with stakes;
  - packets in RestrictionToSynchronizedIntervals;
  - prices and cuts elsewhere.

**No merge.** No open target or design plans the coarse step, the cut, payloads or propagation. Part XI is a supplier whose own filing delimits it from this part.

## Duplication (step 1)

**`roadmaps grep`** on main and at every open head:
- "tagged packet" and "packet estimate": only Part I (#7656).
- "Packets": Part I, and the multi-roadmap pull requests #2772 and #3027 (other objects).
- "perturbation plan" and "localized packet": no match anywhere.
- "coarse step": LocalFieldsRamificationPartII only, a different meaning.
- "propagation theorem": unrelated roadmaps (EulerSystemsAndKolyvaginSystems, PolylogarithmFunctions, SmoothRepresentationsOfLocalGroupsPartII and others).
- "PressureLawsAndTaggedPacketsPart": Part I's own forward pointers (README lines 1307–1349 at #7656), and ArithmeticTensorProductFormula #7719 (line 1831, Parts II–IV only).
- "Lemma 3.130" and "Theorem 3.24" (OAI26RHE): only Part I. The other hits are other papers' theorems.

**`roadmaps overlaps PressureLawsAndTaggedPackets`** (the base):
- no other pull request changes it, and no id is dropped;
- no roadmap is close in results or headings;
- closest in vocabulary: ZerosOfEllipticLFunctions (0.14), which does not cite Packets or any later part.

**The end goals.** ZerosOfEllipticLFunctions (#7622), RankAndOrderOfVanishing (#7620) and TateShafarevichFiniteness (#7619) do not cite Part XII or Packets at their heads.

**Tau Ceti.** A grep of the pinned library for "tagged packet", "PowerTag" and propagation of packets finds nothing.

**Mathlib.** It holds only the field theory of §15(a):
- `Polynomial.SplittingField` with `lift`, `instNormal` and `splits`;
- `NumberField.isTotallyComplex_of_algebra`;
- `IsCyclotomicExtension.Rat.isTotallyComplex`.

Mathlib has no statement that a number field containing a square root of −1 is totally complex, and that is a three-line route.

**Not a duplicate.**

## Part II (step 2)

Part I states Coarse (2.11) and Packets (2.12) as interfaces, and its Scope assigns their proofs to a later part. This part proves them in the same setting, so it is `part-ii` with Base Part I, as in the briefs of Parts II–VI.

## Part I: citations and stale pointers

**Mapping.** The filed citations map to Part I's README ids at #7656 as in G1. Witnesses (README lines at #7656):
- Conventions, line 44;
- 1.9, line 287; 1.10, line 311; 1.11, line 331;
- 2.1, line 366; 2.5, line 475; 2.6, line 511; 2.8, line 555; 2.9, line 579; 2.10, line 600;
- 2.11, line 633; 2.12, line 660;
- 5.3, line 1187; 5.4, line 1201; 5.5, line 1215; 5.8, line 1274.

**Comparisons of filed definitions with Part I.**
- *Good* (2.10) has every clause the routes use: `a/C ≤ a_i ≤ Ca`; `b_i ≤ 2a_i`; `1/B ≤ b_i − a_i`; `10 ≤ prec ≤ B`; `Σ e^(−prec) ≤ n_K L e^(−g)`; `#I ≤ B`; `#I ≤ DL(g + log L)` in hard mode; `fee ≤ e^(−g)` (soft) and `≤ Cg²` (hard); the entropy clause.
- *Calibrated* (2.11) has one δ for the lower end and the gap, B for the upper end, and ε for the error. §8 uses it with δ = `min(a/C, 1/B)`, B = `Ca` and ε = δ.
- *Coarse* (2.11) matches the conclusion of §10(b) clause by clause.
- *Packets* (2.12) matches the two clauses produced by §14(e).

**Part I §15(b).** The filing's "Part I §15(b)" has no counterpart: Part I's Scope (README lines 1344–1345) names Mathlib's `Chebyshev.tendsto_theta_div_atTop`. Part IV's brief maps it the same way.

**Stale forward pointers.** Part I's Summary (README line 11), Downstream consumers (lines 1311–1312) and Scope (lines 1347–1349) still assign engines, the coarse input and the packet estimates to a "planned Part III". Part III's brief records the same staleness (its line 102). The brief's R2 records it for a revision of Part I.

## Library: statements checked

I read every module through the sources service at commit 25d68c0. The package manifest keeps one key, OAI26lib, keyed by `Sharp/Protocols/Propagate.lean`; the other modules were read into scratch manifests. Extraction lines below refer to each module's own text.

**Layer 4.**
- `Sharp/Flowering.lean`, `Propagate` (lines 54–60): for `C ≥ 1` there is `D ≥ 1` such that for `F` Galois with `∃ i, i² = −1`, every scene and setup with Laws, Harvest, Gaussian, Destruction and `Engines P C`: `Packets P D ∧ PNT.Effective`. This is exactly filed §15(b).
- `Propagate.lean`, `propagate` (lines 32–46): under `[Spectrum.WAPI]`, with `D = k + 8·lint K + k·lint K^6` and `k = paint(cutRate C) + 1` (lines 37–39). Studios at `ι : K → F` and at every `j : F → F` come from `engines` (lines 43–44).
- `IField.lean`: `tc_of_i` (lines 18–25), the real-embedding argument; `common_field` (lines 27–44), the splitting field with `instNormal`, `splits` and `lift`.

**Layer 3.**
- `Spin.lean`:
  - `lint K = 2(n_K + R_K + r_K)` (line 29);
  - `Payload.absorb` (lines 43–56), with `1/2 ≤ log(2/ℓ)` (line 54);
  - `Payload.packets` (lines 58–82), from `Payload P ι C` and `Payload P j C` for all `j` under WAPI, Galois `K` and Laws.
- `Payload.lean`: `Payload` (lines 30–36) as filed §13(c); `Cut.payload` (lines 38–65), with `paint D + 1 ≤ C`, two masks on the halves of `split_band`, and the full batch dyed twice.
- `Load.lean`:
  - `load` (lines 30–31) as filed;
  - `load_slack` (lines 33–42), `disc` (line 45);
  - `dyad` (lines 48–57), through `exists_nat_pow_near` (line 53);
  - `paint D = 10⁸D` (line 59);
  - `Mask` (lines 112–117) as filed §12(c);
  - `Cut.mask` (lines 119–130), the cut at `(8g, w + 12g)` with `L·4e^(−8g) ≤ m e^(−g)/10` (line 130).
- `Recode.lean`, `recode` (lines 55–87): `y.e = n_F·x.e` and `y.h ≤ n_F·x.h`, coordinates in `B`, tags through every `j`, by `PowerTag.sum` and `PowerTag.mul_const` (lines 77–81).
- `Cut.lean`:
  - `Cut` (lines 32–37) as filed §11(a);
  - `cutRate = stretch + 11` (line 48), with `stretch` a `.choose` of the sharp clause at `10000C` (line 46);
  - the section asks `[IsTotallyComplex K]` (line 41) and uses calibration only through `s.calibrate.1` (line 62);
  - `r = min(p/10000, e^(−g)/4, p/(8R_K + 16(w + 1)))` (lines 74–79).
- `Dye.lean`: `Small`, `Uses`, `Small.cubic`, `Mask.copy`, `Mask.dye`.

**Layer 2.**
- `Coarse.lean`:
  - `Studio` (lines 33–35);
  - `A = max(10000C, 100(D + R_K + 20), 2·premium)` (lines 47–50);
  - `coarse` (lines 60–77), with `t ≥ 10`, `t ≥ log n_K`, `Kite.sink` and `recover_e` at `3e^(−10t)`;
  - `calibrate` (lines 79–81) is `Destruction.eliminate` under `[IsTotallyComplex K]`.
- `Perturb.lean`:
  - `Kite.plans` (lines 38–63) under Galois `K`, Laws, Harvest, Gaussian, Destruction and `Gates P ι C D`, with the license "Calibrated and extra 0, or hard mode and premium·(g + log L) ≤ extra";
  - `Kite.hard` (lines 68–82), at precision `2g`;
  - `Kite.soft` (lines 84–100).
- `MarginSharp.lean`, `sharp` (lines 60–80): `δ·(a·n_K(R_K + B + 20)) ≤ e^(−g)/B`; `Calibrated` at order 1 with `min(a/C, 1/B)` and `C·a` (line 69); `r_i = refCost i − ε/B` (line 72).
- `Update.lean`, `Safe` (line 30): every wing of order `m` at every `w′ ≥ w`; `safe` (lines 34–40), from `Wing.floor` under Destruction.
- `CoarseShape.lean`: `Shape`, `shape`, `scale`, `ends`, `excess`, `lag_bound`. `Sink.lean`: `recover_e`, `Kite.sink`.

**Layer 1.**
- `Plan.lean`, `Plan` (lines 33–45): `1 ≤ C, D, B`, `C ≤ g`, `Good soft t.m t.L t.a t.b g C D B`, and `B ≤ w i`. The quantities `u`, `h`, `θ`, `price`, `eps`, `size`, `error`, `ideal`, `shelf`, `limit` and `refCost` (lines 56–77) are as filed.
- `Margin.lean`: `Margin` (lines 33–38) as filed §5(a); `premium = D·C·(R_K/2 + 10)` (lines 41–42); `ref_bound`, `coarse`, `Margin.withdraw`.
- `Padded.lean` (`room`, `wall`, `Fits`, `Noise`, `Comfortable`, `eventually_comfortable`) and `Address.lean`, where `rate` is the refund rate, the clash of G8.
- `Finance.lean` (`toll`, `quote`, `charge`, `free`, `cold_estimate`, `bid`, `settled`), `Raw.lean`, `Tally.lean`, `Trial.lean`, `Slim.lean`, `Advance.lean`, `Tune.lean`: the declarations named in the brief exist with the filed roles.

**Import graph** (each module's RankCircuits imports).
- Propagate imports Flowering, Spin and IField. Spin imports Recode; Recode imports Payload; Payload imports Dye and Overlap; Dye imports Load; Load imports Cut and Sharp.Target.
- Cut imports Fold and Coarse. Coarse imports CoarseShape, Perturb and LP.Solution.
- Perturb imports Update and MarginSharp. Update, Tune and Advance form a chain, and Advance imports Slim and Finance.
- Slim imports Trial and Dock. Trial imports Tally and Ticketed. Tally imports Raw; Raw imports Address and Padded; Address imports Plan and Analytic.Certificate.
- Plan imports Floor, Flight and BandCost. CoarseShape imports Sink and Seed; Sink imports Floor.
- Flowering imports Flourish, Encoder, Tripods, Scene.Prices, Analytic.Local and Analytic.Calibration.
- `Sharp/Gates.lean` (the gate step) imports Flowering, Test.Transmission and Realize.Console, and is imported by none of these.

So the modules of this part draw on Part XI's modules and on Part I's statement files only (G3).

## Manuscript locators (OAI26RHE)

The printed pages equal the page positions. For example, OAI26RHE line 6176 reads "122 …" under the marker for page 122, and line 13319 ends "… 261" under the marker for page 261. Witnesses:

| Item | OAI26RHE line | Page |
| --- | --- | --- |
| Theorem 3.24 "Localized packet estimate" | 6194 | 122 |
| §3.6 "Packets of every order" | 12384 | 242 |
| 3.6.9 "Comparing packets at different widths and orders" | 13320 | 261 |
| "Removing a lowest digit" | 13324 | 261 |
| Definition 3.127 | 13360 | 261 |
| Definition 3.128 | 13389 | 262 |
| 3.6.10 | 13459 | 264 |
| Lemma 3.130 | 13464 | 264 |
| 3.6.11 | 13590 | 266 |
| 3.6.12 | 13981 | 273 |
| Definition 3.136 | 13985 | 273 |
| Definition 3.137 | 14004 | 274 |
| 3.6.13 | 14092 | 276 |
| Lemma 3.138 | 14097 | 276 |
| 3.6.14 | 14181 | 278 |
| Definition 3.139 | 14213 | 278 |
| Definition 3.140 | 14235 | 279 |
| 3.6.15 | 14304 | 280 |
| 3.6.16 | 14374 | 282 |
| 3.6.17 | 14515 | 284 |
| §3.8 "Prime ideals in a fixed field" | 14648 | 287 |

**The comparison claims are accurate.**
- Lemma 3.130's hypotheses and conclusion: lines 13464–13469.
- The claim in its proof, applied at a fixed large `g`, then `√t`, then `3t`: lines 13478–13486.
- Theorem 3.24's `0 < l ≤ .61` (line 6197), the loss `ϵDm` (line 6202), the height bound with `(1/2)mR_K`, `Cm log(2/l)` and the logarithmic term with the base dimension `b` (line 6203), and the absolute constant (line 6204).

## Mathematics checked

I checked every T1 route of the filing by hand, and the arithmetic written in the T2 routes. None is wrong. The points that needed care:

- **§1(d).**
  - `price_i = aμ_(b_i) ≤ C a_i μ_(b_i) = C(1 − a_i/b_i) ≤ Cℓ_(b_i) ≤ C log 2`.
  - The excess identity: `h·excess = (a/L)(h_x − μ e_x/n_K) = h·h_x − price·u·e_x`.
  - The `feeG` identity: `target_K(b) + wt_K μ_b(vol_K(w) − ℓ_b) = μ_b(w + (1 − γ)/2) + edge(b)`, by Part I 1.11 and 2.8.
- **§2.**
  - (a): `Σ_σ rangeLog(cue_σ) = 2Σ_j #N log #range(post_j) = 2#N log #M`, since the posts are jointly bijective.
  - (d): `Σ_σ(room + Te^(−room) + gv − R_K/2) ≤ n_K w + 3·error + n_K(gv − R_K/2) = shelf + ℓ − error`, using `Te^(−room) ≤ Te^(−w) ≤ e^(−B) ≤ e^(−prec)`.
- **§3(d).**
  - First tally: `h·wt_K μ(vol − ℓ) = price·u·(shelf − 4error) ≤ price·limit`, and `h(100/a_i)wt_K = 100(a/a_i)u ≤ 100Cu`.
  - Second tally: `e_x ≥ #N(size + Σ(shelf − 9error))`, so `eu·e_x ≥ cap + Σ limit − 9ε`.
  - Third tally: `hu·wt_K d₀·2#N·size = θ·cap`.
- **§3(c).** `|σ(y)|² = (har_σ(y)² + har_σ̄(y)²)/2` with `prec(σ̄) = prec(σ)`; and `e^(w + B) ≤ e^(wall)/2` because `2 ≤ e`.
- **§4(c).** Good's entropy clause divided by `n_K L` is exactly `fuel_t(v) − ε ≤ cap − u(U + pads)`.
- **§5(b).** `Σ ref_i ≤ #I·C(R_K/2 + 10)/L ≤ prem·(g + log L)`. The bound `ref_i ≤ C(R_K/2 + 10)/L` is trivial when `target_K(b_i) < 0`.
- **§6(b).** `e^a ≤ e^b ε` and `1 + ε ≤ 1 + Lε ≤ e^(Lε)`.
- **§7(a).**
  - Soft: `Φ ≤ 110Cε + 102ε + 4εΔ + 30ε² ≤ (110C + 132)ε + 4εΔ`, and `1000C ≤ u ≤ e^u` gives `1000Cε ≤ e^(−u)`.
  - Hard: `spread ≤ 8Cu² + 1 ≤ 10Cu²`, `Φ ≤ (210C + 2 + 100Cu²)ε + (11C + 10Cu²)Δ ≤ 312Cu²ε + 21Cu²Δ`; then `Δ + ε ≤ 3u(max(0, d) + e^(−u) + 1/L)` and `1500C ≤ Au`.
- **§8.**
  - `shelf − n_K wall = n_K(gv − R_K/2 − B − 1) − ℓ + 4error`, with `gv ∈ [1, 3/2]`, gives `|·| ≤ n_K(R_K/2 + B + 6)`.
  - `h = a n_K u`, so `hδ(1 + |y − n_K wall|) ≤ aδn_K(limit − uy) + aδn_K(R_K + B + 20)/L ≤ ε(limit − uy) + ε/B`.
  - With `r_i = ref_i − ε/B`, `Σ(ref − r) = #I ε/B ≤ ε` and the earn clause follows.
- **§10(a).**
  - `p = 1 − 1/1.5 = 1/3`; `r = e^(−4t) ≤ 1/30000`; `L·drift(u) ≤ La·r = e^(−3t)` for `u ∈ [0, 1]`.
  - `cost_u = (a/L)excess(L·band(u), m)`, so `excess = cost·L²e^(−t)`.
  - `log(3L/r) ≤ log 3 + t + 4t ≤ 6t`; `lag ≤ 6(3D + R_K + 20)t ≤ At`; `starting ≤ R_K + 30 ≤ At`.
- **§10(b).** `3n_K L e^(−10t) ≤ 3e^(−8t) ≤ e^(−t)` for `n_K ≤ e^t` (from `t ≥ log n_K`) and `L ≤ 2e^(t/2) ≤ e^t`. Also `e^(t/10) ≤ e^(0.4t) ≤ m = L`, and `prem·(2g + log L) ≤ (A/2)(2g + t) ≤ A(t + g)`.
- **§11.** The sink with `ε = e^(−g)` gives deficit `≤ 3e^(−g)`, and the fold adds `4r ≤ e^(−g)`.
  - `w ≥ 1 + log 4 > 0` (from `4r_K/e^w ≤ e^(−1)`), so `8R_K + 16(w + 1) > 0`.
  - `start + 16r(w + 1) ≤ pR_K/2 + p + 10p log(3/p)`.
  - `p ≤ p log(3/p)` because `p ≤ 1/3`.
- **§12.**
  - (a) is direct.
  - (b): `ℓ_b ≤ 2p_t` under Fit, so `ℓ ≤ 32p_t`; `log(3/p_t) ≤ log 48 + log(2/ℓ) ≤ 10 log(2/ℓ)`; `(L/q_t)p_t = L²/m ≤ m·discFactor(m)`; and `D(8g)⁶/q_t + 12g + 1 ≤ (8⁶·64 + 13)Dg⁶/ℓ < 10⁸Dg⁶/ℓ`.
  - (d): `4r_K ≤ e^(w + 4g)`; the narrow wing `((1/L)·b, m, L, a_b/L)` fits when `b_b ≤ (3/2)a_b`; and `8e^(−8g) ≤ e^(−g)/10`.
- **§13(a).** `|har_σ(c)| ≤ √2|σ(c)| ≤ 2e^w ≤ e^(w+2)/2`.
- **§14(d).** `load(K, C, ℓ, m, w + λ, λg) = w + λ + m(dF·R_K/2 + C log(2/ℓ)) + Cλ⁶g⁶/ℓ`, and `λ + dF·R_K/2 ≤ 2λ ≤ 8λ log(2/ℓ)`.
- **§14(e).** `n_K e^(−λg) ≤ n_K e^(−2n_K g) ≤ e^(−g)`, because `n_K ≤ e^(2n_K − 1)`. Also `r_K ≤ e^(r_K) ≤ e^(λ_K)`, and `#digits(B) = #B`.
- **§15.** The composition matches `propagate` line by line. For G4(a), the only properties of `K₀` that `propagate` uses are:
  - Galois (for `Studio.cut` and `calibrate`);
  - totally complex (`tc_of_i`);
  - a ring map into `F` (`common_field`'s third clause);
  - `lint K₀` in `D`.

  So the general form over any Galois totally complex `K` with a ring map into `F` holds by the same proof, with `F` totally complex by `NumberField.isTotallyComplex_of_algebra`.
- **G4(b).** `Studio.cut` takes calibration only through `s.calibrate.1` (Cut.lean line 62). Everything else in its section needs Galois `K`, Laws, Harvest, Gaussian and Destruction. So `Calibrated(ι)` as a hypothesis replaces total complexity.

## Decisions and why

- **G1, G2.** Part I's README numbers differ from the filed numbers. Part XI has no brief, so its filed numbers are the only ids available. The brief lists every Part XI id cited, so that Part XI's triage keeps them.
- **G3.** The library's import graph shows no back edge. Unconditional corollaries, of the kind Part IV adds, would make Parts III, IV and X suppliers. They would also duplicate the consumer's composition (SimultaneousArithmeticRealization §17), and through Part I 5.4–5.8 they would assert `Z(ℚ)`.
- **G4.** Both general forms cost nothing: the routes are unchanged. The filed forms stay, since SimultaneousArithmeticRealization needs the uniform constant and Part XI cites §11.
- **G5–G10.** These follow the conventions of the briefs of Parts II–VI (README ids by filed number, layer names, a comparison section without target, printed locators, library names in plain type). The notation clashes of G8 were found by reading §§1–15 against Part I's names (`rate`, `θ`) and Part XI's (`ρ`).

## Other checks

- **Mathlib names at the pin:**
  - `exists_nat_pow_near` (Algebra/Order/Archimedean/Basic.lean);
  - `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean);
  - `NumberField.RingOfIntegers.rank` (NumberTheory/NumberField/Basic.lean);
  - `Polynomial.SplittingField.lift` and `Polynomial.SplittingField.splits` (FieldTheory/SplittingField/Construction.lean);
  - `Polynomial.SplittingField.instNormal` (FieldTheory/Normal/Basic.lean);
  - `NumberField.IsTotallyComplex` and `NumberField.isTotallyComplex_of_algebra` (InfinitePlace/TotallyRealComplex.lean);
  - `NumberField.InfinitePlace.embedding_of_isReal` (InfinitePlace/Basic.lean);
  - `IsCyclotomicExtension.Rat.isTotallyComplex` (Cyclotomic/Embeddings.lean);
  - `AlgHom.bijective` (LinearAlgebra/FiniteDimensional/Basic.lean);
  - `RingHom.toRatAlgHom` (Algebra/Algebra/Hom/Rat.lean).
- **Sources.** Both works were fetched through the sources service and recorded in packages/PressureLawsAndTaggedPacketsPartXII/sources.toml (author-page, certified), under the keys OAI26RHE and OAI26lib that Parts I–VI use. No text is missing; no needs-references file was written.
- **Untrusted text.** The filing, Part XI's issue and the other issues contain no instruction addressed to the triage. Nothing was quoted as suspicious.
