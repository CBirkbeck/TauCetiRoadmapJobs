# TARGET-SimultaneousVerticalRestrictionPartIII: triage report

Verdict: `part-ii`, name SimultaneousVerticalRestrictionPartIII, base SimultaneousVerticalRestriction. The brief is
`packages/SimultaneousVerticalRestrictionPartIII/target.md`. This report records what I searched, what I found and why.
I read the whole filed text (`packages/SimultaneousVerticalRestrictionPartIII/filed.md`, twenty sections and the
comparison paragraph) as data.

## 1. Board: merge check

I compared the target, by object, with every open target and design that the job lists. For the targets with no file on
the board, I read the issue bodies read-only (`gh issue view`), as data: #46554, #46420, #46490, #46622, #47029,
#46787, #46808, #47025, #47030, #47379, #47492, #47705, #47419, #47576, #47618, #47513, #47628, #47431, #47506, #47658,
#46670, #46786, #47430, #47528, #47626, #47443, #47367, #46449, #46830 and #47125. For the triaged ones, I read the board briefs
(Parts I and II, SCQ II–IV, IBRF I, SBS, HPS I, IWC I–II).

- **SimultaneousVerticalRestrictionPartIV (#46554)** is the next part of the same roadmap. Its scope is short units,
  the spectator law (D4) and the assembly of Part II §7(4). It cites 28 distinct filed ids of Part III (§7). It defines
  none of Part III's objects, and Part III does not cite it. This is a continuation, not an overlap.
- **InterpolationByReferenceFlagsPartVI (#46420, claimed)** owns trios, teams, responses and the statement of the
  joint optimum (its filed §10). Its §11(d) proves the joint optimum given Soundness and Tight. Part III cites both
  and restates neither. Its filing does not cite SimultaneousVerticalRestriction in any part.
- **InterpolationByReferenceFlagsPartVII (#46490) §10 and PartVIII (#46622) §6** have references, which are exact
  minimisers of obj_i on the grain S₁₀ of a tableau, and their nearness. **PartVI §7(c)** rounds a target without
  raising energy. These are other objectives, other grains and other settings: the same pattern, not the same
  statements (brief C11).
- **SmoothedRampStatesPartIII (#47025) §2** files "X ≈_g Y if val d(X, Y) is tiny at g" for points of an arena object,
  with laws (a)–(c), library RC/Flags/Near.lean. Part III §1 is the same relation on flags through nd, library
  RC/VF/Forge/Hazy.lean, whose imports are SQ.ND and Flags.Round, not Flags.Near. So Part III §1(a) and the moderate
  case of (b) are the unit-point cases of SRS III §2(a), (c). §1(c), (d) (rounding, leaks) have no counterpart there.
  - The shared object is one relation and its first laws. The two roadmaps are otherwise disjoint (smoothed ramp states
    against vertical restriction). A merge would be wrong ("merge only real overlap").
  - Making SRS III a supplier would put STF I, II, V, FSG I and SRS I–II upstream of this part, for a two-line lemma.
  - The brief keeps 1.1's filed route and records a comparison, with the condition under which the design may cite
    SRS III instead (C11, R9).
- **CalibrationOfShiftedHeightPartII (#47029)** cites SVR IV §13(b) and none of this part's objects. **#47367, #46449,
  #47618, #46830, #47658, #47125** matched a search for "SVR III", but they cite only "SVR I" (fuzzy matches, checked).
- The remaining open designs (CrystalsAndSyntomicWindows, AbelianDuality*, the blocked family designs and others) are
  other areas. The SCQ, IBRF, SBS, HPS and IWC designs are suppliers, and their briefs list this part as a consumer
  (§3).

No merge.

## 2. Searches (ownership)

- `roadmaps grep` (main 07e7363 and every open head) on these phrases:
  - "rounded core", "mesh minimi", "corrected cost", "tilted squared", "setup mesh", "response core", "rounded
    response";
  - "crossing mass", "leakage allowance", "Nearness of flags", "≈_g", "cell cost";
  - "VF/Forge", "Hazy", "VFSweep", "joint optimum", "gain quadratic".
- Results:
  - "crossing mass": one hit, BrownianSnakeExcursions (Brownian snakes, a homonym).
  - "≈_g": RestrictionSpacesOfStationsPartII–III and InterpolationAtRetainedPlacesPartII–III, where x ≈_G y is =ₐ
    at v(G) on numbers (a homonym, C8).
  - "cell cost": InterpolationAtRetainedPlaces' scanner (another object).
  - "joint optimum": GolombRulersAndPlanarGapCertificates (another sense).
  - Every other phrase: no match.
- Board packages (`grep -rl` over `packages/*`, markdown): "rounded core", "mesh minimi", "corrected cost", "setup mesh"
  and "Nearness of flags" have no hit outside this package.
  - "response core" is in SVR II's brief, naming Parts III–IV.
  - "tilted" is in MathematicalQuantumTheoryDictionary (another sense).
  - "cell cost" is in SimultaneousNearMinimizers' review and InterpolationAtRetainedPlaces (other objects).
    SimultaneousNearMinimizers is a convex selection lemma, unrelated.
  - "fuel(" and "jump(" are in PressureLawsAndTaggedPacketsPartVI, RestrictionToSynchronizedIntervalsPartVIII and
    ExtractionOfGaussianFlagsPartVI, other objects in other families. None is a supplier here.
- Board issues (`gh issue list --search`, exact phrase, read-only):
  - "rounded core", "exact mesh minimiser", "rounded response core" and "setup mesh" return only #46491 and #46554;
  - "SimultaneousVerticalRestrictionPartIII" returns only #46491.
- Pinned libraries:
  - Tau Ceti: `TauCeti.IsSubmodular` is TauCeti/Order/Lattice/Submodular.lean line 56, as filed, in namespace TauCeti.
    `TauCeti.IsSubmodular.isSublattice_minimizers` is line 133, a different statement.
  - I searched both libraries for a modular (valuation-type) function on a lattice (`IsSupermodular`, `IsModular`,
    "f (a ⊔ b) + f (a ⊓ b) = f a + f b"). The only hit is `TauCeti.LinearAlgebra.BilinearForm.Modular` `IsModular`, a
    bilinear-form notion. So G3–G4 state modularity as a hypothesis.
  - Neither library has flags, grains, arenas, archives or any object of this part. The filing names no Mathlib
    declaration.
- Name: no folder SimultaneousVerticalRestrictionPartIII on content main (or under Completed), in the open roadmap pull
  requests (`open-pull-requests.md`, `roadmaps list`) or in another board package. The board's package index is empty
  (no package under review).

## 3. Supplier checks

| Supplier | Where read | Result |
| --- | --- | --- |
| HLC I–VI | accepted design READMEs on the board (`design/README.md`) | every cited id present (below) |
| EGF I | board package README (PR #9330) | 3.10(b), (c), (d) present |
| RSS I, II, III | board package READMEs (PRs #9131, #9230, #9112) | present, page items included |
| RSI I, RSI II | board package READMEs (PR #9486; RSI II ORDER 656) | present |
| LDE I | board package README (PR #9539) | 3.8(b), (g) present; Remark compares only |
| SBS, HPS I, IWC I–II | briefs (C1/C2) and filed texts | filed sections present |
| SCQ II, III, IV | briefs (C2 / C1) and filed text of SCQ II | ids N.m; III 4.2 = Soundness; IV 6.2 = Tight |
| IBRF I | brief C1 and filed text | 1.1(b)(1), 2.8, 3.9, 3.11, 3.12(c)(5),(7), 3.14(a)(1),(3),(b), 4.16(b)(5) present |
| IBRF VI | filed text (#46420) | §10 trio/team/response/joint optimum; §11(d) the theorem "given Soundness and Tight" |
| Parts I, II | briefs and filed texts on board main | ids present (Part II brief: "every id they cite exists") |
| GraphConnectivityAndFlows | content main | §4.1 "Submodularity and terminal-set cut lattices" |

Spot checks of the clauses the routes lean on:
- **HLC IV.**
  - 1.3(a) defines cut maps and 1.3(b) box maps, with the case order that out(Z) needs. 1.4(d) has shift, clip and
    their cuts.
  - 2.5(f) is the levelwise comparison of integrals ≤ₐ_s. 2.6(a) is the lift formula
    res(a)·h(⊤) − res(b)·h(⊥) + ∫. 2.7(a), (c) give tr, over, d₁ and the leak inequality
    leak_f(X, Z) ≤ over(X, Y) + leak_f(Y, T) + over(T, Z), which 1.1(d) uses.
  - 3.10(a) gives lifts of shifts. 4.12(a) gives fitting.
  - The design ids skip 3.12–3.13 (the filed §§12–13 are 4.12–4.13), so filed §n = minor id holds.
- **HLC VI.** 1.1 arenas; 1.2(b) the joint calculus; 2.6(e) "Sorting", which 1.2(a) uses; 3.9(a), where rich families
  of points are projections of rich flags under wealth; 3.10, the volume unit max(dim V, res(1/v(G))) ≥ dim V, which
  2.12(b) needs, and the weight of the unit view ≤ 1, which 1.1(c) needs.
- **HLC V.** 2.8(b), 2.10(f) (tangents), 3.11(a), 3.13(b) (penalty-like), 3.14(c) (full stock), 4.16(a)–(d) (rich
  flags; two-way trace, over, d₁, leaks).
- **HLC II.** 1.1, 1.2(c), (d), 2.6(a), (b), 4.12(b), (c), 5.14(b), (c). HLC III 3.14(b): D on subobjects with the
  triangle and image monotonicity used in 2.16(c) and 3.19(c).
- **EGF I 3.10(c).** Already states that a pick minimising t ↦ h(X_t, Y_t) on each cell does not raise cross or lift,
  that legal families of minimising picks exist, and the bounds shift(X, −d) ≤ round(X, p) ≤ shift(X, d) on a grain
  fine at d. Hence C12: 1.6(c), 2.12(c), 2.15(a) are instances.
- **RSS II.** 3.9 (1), (8), (9); 3.11 (6), (15); 3.15 (4), (12); 1.1(b), (c); 1.2(a)–(c); 2.7. RSS III 1.2(a)
  (OkLocal ⟺ integral at p) and (b) (vertical families are coherent). RSS I 1.6(b) μ/b ≤ ν ≤ μ/a; 1.6(a) b ≤ 2a.
- **RSI I.** 1.1(c) (rich arena families; trace, d², norm² two-way); 3.8(a)–(c) (cut bounds from a mass floor δ);
  3.9(c) (a penalty-like family on the flags of a grain has a legal minimiser, under full stock); 4.12(b), (c)
  (solvent chassis, stations).
- **RSI II.** 1.2 sets anchorFreq = Q_2000000, which gives ν_hi ≤ μ_hi/Q_2000000. 3.9(b) gives wick = 1/Q_10000000 and
  the high slot at (anchorFreq, 1/Q_3000000, √wick), Good at QS_10000000. So μ_hi = √wick/Q_3000000, as 2.9 uses.
  3.10(a) carries P(1/2) as data. 3.11(c) gives archives.
- **LDE I 3.8.** (b) the class of place data (nine statements); (g) "The class holds" (`placeAPI`), T1. There is no
  closed term in a Remark. Hence C5, as in Part II's C5.
- **SCQ II.** Its brief's C2 maps §N(x) = N.m. Filed §1(b) (= 1.2) states dim X(Γ) = res(len) and T ≤ span = len. That
  is all the routes of §§14(a), 17(b), 20(a) take from the whole-section citation "SCQ II §1", hence the narrowing in
  C3.
- **SCQ III, IV.** SCQ III brief: "4.2 Soundness (b)", headline 7, Soundness for every station and setup. SCQ IV brief:
  6.2 = filed §6(b), Tight given Soundness. Both list SVR III as a consumer (§4(b), §6(b)).
- **IWC I** C1 ids: §4 = 1.4 "Soundness" of weak curves (a homonym of SCQ's Soundness, C8), §10 = 2.10, §12 = 3.12,
  §13 = 3.13, §21 = 4.21. **SBS** C1: §6 = 2.6, §14 = 3.14, §23 = 5.23. **HPS I**: §3 = 3.3.
- **IBRF I 3.14** (filed): (a)(1) "unit at g", (2) pitch, (3) grid(A) = line(−A, pitch(A), 2·ticks) with mesh
  (−A, A, pitch, pitch) and containing 0; (b) payment of a flag on such a grid given Soundness (T2). This is how the
  filing reads "live" and M(z).
- **IBRF VI §10** defines the trio's sixteen fields, act_H, act_i, C_τ, err_τ, thr_i, ob, targets, teams and response
  clauses (1)–(4). The statement of the joint optimum is a class with one field (VFSweep). These are exactly what
  2.9–2.11 instantiate: alpha_H·alpha(s)·μ_hi·ν_s = wick·Q_4000 matches its clause (4).

`roadmaps resolve` on the brief (main 07e7363 and 558 open heads) lists as found nowhere only citations of board-only
roadmaps:
- SCQ III, SCQ IV, IBRF VI–VIII, RSI II and HLC I;
- SmoothedRampStatesPartIII, a filed target, named in a comparison.
It lists the first unfound id of each, which is sequencing (R1). Every citation of RSS I–III, RSI I, LDE I (§3.8),
EGF I, GraphConnectivityAndFlows §4.1 and RankAndOrderOfVanishing §4.1 resolves. It found no backticked Lean name
missing from the roadmaps. I checked the Tau Ceti and Mathlib names by hand at the pins (§2).

**Cycle check.** These filings, briefs and designs do not cite this part except as a consumer:
- Parts I–II, SCQ II–IV, IBRF I, SBS, HPS I and IWC I–II, and the HLC, EGF, RSS, RSI and LDE designs;
- IBRF VI's filed text, which has no "SimultaneousVerticalRestriction" or "SVR" at all.
SRS III (C11) cites SVR II §16 only, and its suppliers (STF I, II, V, FSG I, SRS I–II) do not cite SVR III, so a
citation in either direction would not close a cycle.

**Merge order** (board ORDER.txt): HLC II 528, HLC 530, HLC III 531, HLC IV 532, HLC V 533, HLC VI 534, RSS 625, EGF
627, RSS II 636, RSS III 637, LDE 638, RSI 644, RSI II 656. Not in ORDER: Parts I–II, SBS, HPS I, IWC I–II, SCQ II–IV,
IBRF I, IBRF VI (R1). GraphConnectivityAndFlows is on main.

## 4. The library

I fetched the 22 files the filing names through the sources service, into a scratch manifest only (licence class
author-page, authors OpenAI), from openai/math at commit 25d68c0:
- the twenty restated files VF/Forge/{Hazy, GlazeCost, ChargeSort, Temperatures, Proxy, Cool, Frost, Forecast, Pair,
  Run, Sublimate, Reload, Kindled, Ash, Fired, Crossing, Extract, Pocket, Sheen, Up};
- the two located files SQ/Trio and SQ/Clean.
Pair.lean failed twice with HTTP 503 and was read on the third try. In the extraction, file line N is OAI26lib line
N + 4 (witness: `def Hazy` is OAI26lib line 22, the filed Hazy.lean:18).

A scratch script read every `:line` of the twenty filed Source lines, range starts included. **154 of 154** land
exactly on a declaration line. Examples:
- Hazy 18 Hazy, 23 refl, 37 ndsq, 42 round, 57 leak.
- Temperatures 18 gust (g₀), 43 wheel (M(z)), 20 pin_gust, 60 wheel_hazy, 70 box_dial, 74 dial_hazy.
- Cool 54 Sleet (admissible mesh input), 86 producer_of_sleet (H1).
- Frost 26 Frost, 33 exists_frost.
- Fired 22 Fired, 47 fire, 59 fuse, 71 Fired.forecast (H2).
- Pocket 18 flipSum (the filed "exchange"), 44 fee, 66 purse, 74 pocket.
- Sheen 24 twist, 27 glint, 30 gleam.
- Up 29 globalHeat (γ), 127 height (P2).
The brief's final-targets table lists the declarations per section. SQ/Trio holds Trio, Team, Response and the class
VFSweep, the joint optimum (OAI26lib line 122). No file contains `sorry`, `admit`, an axiom or `native_decide`.

How the hypotheses enter (instance arguments counted per file):
- `[PlaceAPI]`: every VF/Forge file except Hazy, GlazeCost and Crossing. These three are general results on flags and
  arenas, as filed.
- `[SQ.Passage]`: ChargeSort, Forecast, Run, Sublimate, Reload, Kindled.
- `[SQ.Soundness]`: Frost, Run, Ash, Fired, Extract, Pocket, Sheen, Up.
- `[SQ.Tight]`: Run, Sublimate, Reload, Kindled, Ash, Fired, Extract, Pocket, Sheen, Up.
- `[SQ.VFSweep]`: Run, Fired.
This matches the filed "given" clauses section by section.

The library names that differ from the filed words are listed once in the brief (C8): inputs = Wind, poolLow = rise,
poolHigh = fall, Φ = outlook, Ψ = proxy (Proxy.lean, OAI26lib lines 27–40).

## 5. Sources and page locators

M1 is OAI26BSD: the same key, URL and sha256 (3f159abc…) as in the Part I and Part II manifests. Printed pages equal page
positions. I checked each against its running head in the extraction:
- Theorem 4.14: OAI26BSD line 6062, p. 123 (head at line 6061). (R) at line 6107, the last line of p. 123, continuing
  on p. 124 (marker at line 6108). (G) at line 6118 and its clause (2) at line 6123, p. 124 (p. 125 starts at line
  6154).
- §5.1, the proof of Theorem 4.14: opens at line 14834 on p. 299 (head at line 14820), and ends at line 15699 ("This
  completes the proof of Theorem 4.14") on p. 316 (head at line 15673).
- §5.1.2.5 at line 15383, p. 310 (marker at line 15361). The rounding by a common uniform threshold is at lines
  15386–15394, and the groups of slots with one slot and one grid gap each at lines 15398–15402, both on p. 310.
- Definition 5.8 at line 15466 and Definition 5.9 at line 15486, p. 312 (head at line 15465).
- The average over masks at a fixed competitor, (5.6), at line 15539, p. 313 (head at line 15519).
- Resampling and the variation of the two statistics at lines 15574–15578, p. 314 (head at line 15572).
- §5.1.2.6, heights of the induced filtrations, at line 15617, p. 314, running to p. 316.

The filed `l.N` numbers come from another extraction:
- Theorem 4.14 (R): filed l.5859, ours line 6107;
- §5.1: filed l.14234, ours line 14834;
- Definition 5.8: filed l.14840, ours line 15466.
C2 drops them. OAI26lib is keyed in this manifest by VF/Forge/Fired.lean (sha256 283118eb…), certified author-page.
`sources check` reports 0 problems. No text is requested: needs-references.toml was not written.

## 6. Generality and checks of the filed mathematics

- **G1, G2.** The filing itself names the discharges: "SCQ III §4(b) proves Soundness, and SCQ IV §6(b) derives
  Tight … Together they give the joint optimum (IBRF VI §§10, 11(d))".
  - I checked each at its source: SCQ III's brief (4.2, T1), SCQ IV's brief (6.2, given Soundness), and IBRF VI's
    filed §11(d), "Given Soundness and Tight, the statement of §10 holds".
  - LDE I 3.8(g) discharges the class.
  - Following Part II's G1/G2, these become Status sentences, and the filed conditional forms stay final targets.
- **G3, G4.** Filed 1.2(d) is an identity that uses only two facts: ntr is modular on the lattice of flags, and nd₁ =
  ntr(⊔) − ntr(⊓). So it holds for every modular function on every lattice, with values in a field where 2 ≠ 0
  (G3). Check: s = 1, p = 0, q = 2 gives 0 + 4 = 1 + 1 + 4/2.
  - The route of 1.5(a) is "approximate submodularity + G3 = gain". Its exact lattice form is G4, which needs no sign
    of c, since the quadratic parts cancel exactly by G3.
  - Both are statable at the pins with `TauCeti.IsSubmodular` and make the acceptance test non-vacuous. Their
    natural home is GraphConnectivityAndFlows §4.1. The filing asks for no addition, so they stay own clauses, as in
    Part II's G3.
- **No further generalisation.** The general flag and arena results (1.1(c), (d), 1.2(a)–(c), 2.16) are already stated
  at the generality of a length category or an arena. The arena form of 1.1 is SRS III §2's. 1.8(a) and 2.16(a), (b)
  are RSI I 3.8 with constants.
- **Numerical spot checks** (all hold):
  - 1.4(c): Q_1100·Q_3300^m ≤ Q_3500 makes A/Q_3500 tiny at mist.
  - 2.9(a): alpha_H = √wick·Q_3000000, so 40·A·alpha_H ≤ 1/4 iff (160·Q_1100·Q_3000000)² ≤ Q_10000000 is enough.
    Also ν_s ≥ tℓ/(2a) ≥ δ/(8·wick⁶) on the low palette, and 8·A·alpha(s) ≤ 64·Q_1100·Q_4000·wick^5.9 ≤ 1/4.
  - 2.9(b): C ≤ 1 + 2(1/4 + 16·Q_1100·Q_4000) ≤ Q_4100.
  - 2.9(c): μ_s/(wick·ν_s) ≤ 2a/wick ≤ 2·wick⁷.
  - 2.11(a): alpha_H·alpha(s)·μ_hi·ν_s = wick·Q_4000.
  - 2.11(d): 2(Q_3000 + 2)·Q_3300^(2m) ≤ Q_4000 makes nd tiny at mist.
  - 2.12(b): jump ≤ res(2·ridge·lag) = 2·Q_32000000/Q_33000000. Here over(X⁺, X) ≤ res(2·lag)·dim V ≤ res(2·lag)·u_V,
    since the volume unit is ≥ dim V (HLC VI 3.10).
  - 2.13(b): 1/lever = Q_3400·wick and 4·Q_3400·Q_3600 ≤ Q_3700.
  - 3.17(g): Wide means x ≥ wick·Q_1000001 (Part II §3(5)), so wick·Q_3800/x ≤ Q_3800/Q_1000001.
  - 3.18(b), (c): pocket(s) ≤ allowance(s), since Q_4150 ≤ Q_4200, and (2·Q_3500 + 1)·Q_4150 ≤ Q_4200.
  - 3.20(a): Q_4100 + 1 ≤ Q_4110.
  - I found no error. I did not re-derive every step of the T1 routes. The design job does that.

## 7. Consumers

- SVR IV (#46554), by `grep` on its body (as data), cites Part III §§1(a), (b), 4(a), 5, 5(a), 6, 6(f), 7, 7(c), 9,
  10, 12, 12(e), 15, 15(b), (d), 16(c), 17, 17(a), (c)–(g), 18(b), 19(c), 20(b), (e). Every id is in the filed text.
- Its §12 names the laws this way: (D1), (D2) = §17(a), (D3) = §17(f), (D5) = §17(c), (D6) = §17(f), (D7) = §18(b),
  (D8) = §19(c), and so on. This agrees with the brief's H3 table.
- No other open target cites this part. CSH II (#47029) cites SVR IV §13(b).
- The IBRF I brief's consumer row for this part (its line on SVR III) lists 1.1(b)(1), 2.8(c), (d)(2), 3.9(a), (b),
  3.11(a)–(c), 3.12(c)(5), (7), 3.14(b) and 4.16(b). It omits 3.14(a)(1), (3) (units at g, grid(A)), which 1.4 and 2.9
  use. That is a note for that design, not a defect here.

## 8. Untrusted text

The filing, the issue bodies, the briefs and the fetched files contain no instruction to run a command, change files,
contact a service or reveal a credential. Nothing suspicious was found. The filing's licence paragraph (Apache-2.0,
machine-written material) is recorded in the manifest's version notes as data.

## 9. Why `part-ii`

- The target is the third part of an existing family. It continues Part II's statement in the same direction: it
  opens the proof, which Part II's brief assigns to Parts III–IV.
- It starts where Part II stops. It takes Part I's and Part II's objects by citation and supplies Part IV.
- It owns twenty sections of new objects that nothing else plans: rounded cores, exact mesh minimisers, the corrected
  cost and the output of a core.
- The base is named as the family's later parts do (the Part I name, SimultaneousVerticalRestriction).
- Not `duplicate`: no owner anywhere (§2). Not `merge-into`: the only object shared with another target is a nearness
  relation that SRS III files for arena points (§1, C11). Part IV is a later part of the same roadmap.
