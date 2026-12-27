# TARGET-SimultaneousVerticalRestrictionPartII: triage report

Verdict: **part-ii**, name **SimultaneousVerticalRestrictionPartII**, base **SimultaneousVerticalRestriction**. The brief
is `packages/SimultaneousVerticalRestrictionPartII/target.md`. The manifest is
`packages/SimultaneousVerticalRestrictionPartII/sources.toml` (2 entries, `sources check`: 0 problems). No
`needs-references.toml` was written: every text needed was read legally.

## 1. Board: merge check

I read the whole filed text (`filed.md`, board issue #46287) and Part I's brief and report (on the board's main). I
fetched the board's `origin/main` read-only and re-listed `packages/` before writing the supplier table. I saved, with
`gh issue view --json body`, the bodies of the open targets that might share the objects and read them as data:
- the sibling parts SVR I, III, IV (#46177, #46491, #46554);
- SimultaneousTranslatedFlags I–VI (#46270, #46360, #46405, #46449, #46648, #46808);
- InterpolationByReferenceFlags VI–VIII (#46420, #46490, #46622);
- CalibrationOfShiftedHeightPartII (#47029), SmoothedRampStatesPartIII (#47025), LiftedTorsionGridInterpolationPartIII
  (#46830), FrobeniusShearsOnGrids IV, VI (#47125, #47367), GaugeChangeByExchangePartIII (#47618),
  PresentationsOfRampStatesPartIII (#47658).

I also read the triage briefs of the suppliers on the board (MinimalCostLifts I–II, SpecializationToCommonQuotients
I–IV, InterpolationByReferenceFlags, and the filed texts of SlotBundlesOfStations, HorizontalLengthAndPrimeStencils,
InternalWeakCurves I–II), the accepted HyperfiniteLengthCategories designs and the RestrictionToSynchronizedIntervalsPartII
and LocalDifferentsThroughEmbeddings packages.

Findings:
- **No target or design plans these objects**: outputs (Y, K) on all slots and sections, the twelve laws, systems of
  leakage allowances, the score grid, Sized and Wide widths, admissible inputs, the penalised cost with its pool
  penalty, near-minimisers on the score grid, produced outputs, the statement of simultaneous vertical restriction,
  regions with expense, charge and bar, and the rail contract.
- **Parts III and IV** prove the statement and cite this part dozens of times as "Part II". They are later parts of
  the same roadmap, not overlaps.
- **InterpolationByReferenceFlagsPartVI–VIII** use *output* for an output of a sweep, a triple (x, π, Z) (#46420:
  "u = (x, π, Z) an output of q"). Another object with the same word (brief C8).
- **PreparationAtComplexPlacesPartIII**'s brief lists this part's *near-minimiser* among near words (its C8).
- MinimalCostLifts I–II, InterpolationByReferenceFlags, SpecializationToCommonQuotients I and II list this part as a
  consumer in their briefs. SpecializationToCommonQuotientsPartIII and IV name only Parts III–IV.

So there is no merge.

## 2. Searches (ownership)

- `roadmaps grep -i --fixed` (main and every open head), one phrase per call, in a background loop: "vertical
  restriction", "rail contract", "leakage allowance", "score grid", "low palette", "near-minimiser", "admissible input",
  "penalised cost", "Region.bar", "VF/Producer", "Tunnel/Tariff", "expense of a subobject",
  "SimultaneousVerticalRestriction".
  - "vertical restriction": only PainleveEquations and SymplecticGeometry, on restriction of a vertical distribution.
  - "near-minimiser": only SimultaneousFeasibilityOfPricesPartII, on Ekeland's principle.
  - "admissible input": 44 lines, all unrelated (automorphic forms, sorting, étale sheaves, von Neumann algebras…).
  - Every other phrase: no match on main or in any open roadmap pull request.
- Board packages (`grep -r` over filed.md, target.md, README.md): "rail contract", "leakage allowance", "score grid"
  occur only in this filing. "SimultaneousVerticalRestrictionPartII" occurs in the briefs of MinimalCostLifts I–II,
  SpecializationToCommonQuotients I, PreparationAtComplexPlacesPartIII and Part I, each as a consumer or a homonym.
- The board's package index (`board-packages-index.txt`) lists no package under review. The name occurs in no line of
  the open pull requests list and in no folder of main or Completed.
- Pinned Tau Ceti: `TauCeti.IsSubmodular` (Order/Lattice/Submodular.lean:56) and `TauCeti.moreauYosida`
  (Analysis/GradientFlow/MoreauYosida/Basic.lean:88) are where the filing says. The submodular file has
  isSubmodular_const, isSubmodular_finsetSum, add, comp_latticeHom, isMinOn_sup_inf, isSublattice_minimizers,
  sub_le_sum_insert_sub, union_le_of_insert_le, eq_card_of_subset, nsmul_le_sum_of_le_card_filter_mem, sdiff_add_sdiff_le:
  nothing like G3 (no bound f(a ⊔ b) ≤ f(a) + f(b) for nonnegative f, no tolerant form).
- Pinned Mathlib: `AddSubgroup` (Algebra/Group/Subgroup/Defs.lean:305), `Set.OrdConnected` (Order/Interval/Set/Defs.lean:91),
  `IsOrderedAddMonoid` (Algebra/Order/Monoid/Defs.lean:29). No convex-subgroup structure: a grep for "convex subgroup",
  `ConvexSubgroup`, `IsConvex` under Algebra/Order found nothing, so G3 is phrased with `Set.OrdConnected`.
- GraphConnectivityAndFlows §4.1 (main) defines submodularity through `TauCeti.IsSubmodular` and states sublattices of
  minimisers, not G3. OptimalTransport §10.4 (main) is "Moreau–Yosida resolvents and implicit Euler steps", as filed.

Conclusion: not a duplicate.

## 3. Supplier checks

| Supplier | Where read | Result |
| --- | --- | --- |
| HLC I–VI | accepted design READMEs on the board | every cited id present (headings listed) |
| RSS I, II, III | `roadmaps show` at #9131, #9230, #9112 | present |
| RSI I | #9486 | 4.12(b)–(c) present |
| RSI II | board package README (ORDER 656) | 1.2, 3.8–3.11 present |
| ECE I | #9292 | 4.12, 4.13(b)–(c) present |
| EGF I | #9330 | 3.10(d) present |
| LDE I | board package README (#9539) | 3.8(b) statement 7, 3.8(g) present |
| SBS, HPS I, IWC I–II, IRF I, SCQ I–II, MCL I–II | briefs and filed texts | filed sections present |
| SCQ III | brief | headline 7 = §4.2, Soundness and Passage for every station and setup |

Spot checks of the clauses the filing leans on:
- **HLC III.** The filed "§7(d)" is design 2.7(d): "dim(U ⊓ V) + dim(U ⊔ V) = dim U + dim V; D(U, V) = dim(U ⊔ V) − dim V"
  for zones; 3.14(b) carries D to subobjects. HLC III's design ids are layer.filed§ (2.7, 3.14), with extra sections
  0.21, 2.22, 3.23 that move nothing.
- **HLC II/IV/V/VI.** 1.1, 1.2, 2.6, 4.12, 5.14; 1.1, 1.2, 2.6, 2.7, 4.12; 2.5, 2.8, 3.11–3.14, 4.16; 3.10 ("Volume
  views; fine and unit points of a flag").
- **RSS II.** Its 1.4 is "Motors, chassis and sheets"; clause (b) defines the cold section V(x) and the cold slot
  X(s) = V(μ_s), which is the filed "RSS II §4(b)". 3.9 (1): "Live s: ev(s, μ_s) = id of X(s)", the filed "§9(1)".
- **RSS III 1.2(d)**: "diff(p) ≥ 0, and diff(p) = 0 if not Ram(p)" (with rd and residue sums), as the filed §1 route uses.
- **RSI II 3.10(a)**: a filing carries "a proof of the effective prime count P(1/2) of RankAndOrderOfVanishing §4.1,
  carried as data". Hence C4.
- **RSI I 4.12(b)–(c)**: solvent chassis (full stock, wealth), anchorages, stations; locators include Station.warm
  (used by stood for (R1)).
- **ECE 4.12**: the base has "p ≤ C for p ∈ 𝔅"; 4.13(b): adequate fields with [S : ℚ] dividing C·ℓ^(kC).
- **EGF 3.10(d)**: line(a, r, n), the grain of the points a + k·r, k ≤ n, with mesh (a, a + n·r, r, r) for r ≥ 0.
- **LDE I 3.8.** (b) lists nine statements; statement 7 is diffLog(K, p) ≤ log p − log‖[K : ℚ]‖_p. (g) "The class holds"
  (`placeAPI`), status T1, statement 7 by the different exponent bound of Tau Ceti. The Remark compares statements and
  names no closed term: hence the correction in C5.
- **SBS filed §15**: (c) the identity budget max(0, x − y)·ν_s; (d) ev(s, x) from sec(x), budget 0; (e) tax(s) =
  (K0 + 2)·self_s with K0·self + μ·ν ≤ tax(s); (f) the critical slot, budget tax(s). This is exactly the route of 1.8.
- **MCL I filed §§5–7**: good bars (G1)–(G7), ready families §6(b), tube §7(c)–(d); MCL II §3 drops, §4 refinement.
  The id maps are their briefs' C1 (MCL I: 1.1, 2.2, 3.3–3.4, 4.5–4.7; MCL II: 1.1–1.4).
- **IRF I** brief C1: 1.1–1.5, 2.6–2.8, 3.9–3.14, 4.15–4.18; its Consumers table lists this part with 1.2(a), (c)(3),
  (4), 3.9, 3.11(a), 4.16(a)–(c), 4.17(a), (b), 4.18(a)–(c), which matches the filing.
- **SCQ II** brief C2: §N(x) = N.m. Its G1 (bare setups) gives G4 here; its C1 and C6 give C4 and C6 here.
- **SCQ I** brief C1: §2 → 2.2, letters kept.

`roadmaps resolve` on the brief (main 9c0ef69 and 563 open heads) lists as found nowhere only citations of the
board-only suppliers (SCQ II–III, MCL I–II, IRF I, RSI II, HLC I/II/V/VI, SBS, IWC I): sequencing, as C3 and R1 say.
Every citation of RSS I–III, RSI I, LDE I (§3.8(g)), ECE, EGF, RankAndOrderOfVanishing §4.1,
GraphConnectivityAndFlows §4.1 and OptimalTransport §10.4 resolves. It found no backticked Lean name missing from
the roadmaps; the Mathlib and Tau Ceti names were checked by hand at the pins (§2).

Cycle check: no supplier's filing, brief or design cites this part except as a consumer. SCQ III (needed only for G2)
names Parts III–IV as consumers and nothing of this part.

Merge order (board main's ORDER.txt, identical to the checkout's): ECE 93, HLC II 528, HLC 530, HLC III 531, HLC IV 532,
HLC V 533, HLC VI 534, RSS 625, EGF 627, RSS II 636, RSS III 637, LDE I 638, RSI 644, RSI II 656. Not in ORDER: Part I,
MCL I–II, SCQ I–III, IRF I, SBS, HPS I, IWC I–II (R1). GraphConnectivityAndFlows and OptimalTransport are on main.

## 4. The library

I fetched the 22 files the filing names through the sources service (cache only, no manifest, licence class
author-page with the authors OpenAI): VF/{Setups, Output, Config, Dawn, Cost, Pool, Producer, Entry, Region, Ranges,
Expense, Ratio, Length, Rebate, Sideways, RichRegion, RichPool}, Tunnel/{Deck, Tariff, Stand}, Lens/Stencil, Trop/Defs,
openai/math at commit 25d68c0. In the extraction, file line N is OAI26lib line N + 4.

A script (scratch `tools/checkloc.py`) read every `name :line` pair of the filed Source lines: **137 of 137** named pairs
land on a line naming that declaration. Five more filed pairs are descriptions, not names, and land on the right
declarations by hand: "the law :35" (VF/Output: the Law instance), "the zero :53" (the Zero instance), "inhabitant :58"
(the Inhabited instance), "the instances :19, :20" (Tunnel/Deck: the Fact instances for topS < G and gS < G), and "three
private lemmas :17, :21, :28" (Tunnel/Stand: we_eq, we_le, we_neg_ratio). The unnamed RichRegion lines :19, :29, :32 are
rich_send, penalty_expense and penalty_charge (OAI26lib lines 23, 33, 36), and Lens/Stencil :114 is Eligible, the hit
predicate (OAI26lib line 118). So 142 locators in all. No file contains `sorry`, `admit`, an axiom or `native_decide`.

How the hypotheses enter:
- VF/Producer has `variable [PlaceAPI]` (file line 14); the class Producer has the one field run, quantified over
  archives, testable I of the lowest universe and legal input families, with Ready the admissible inputs.
- Tunnel/Tariff puts `[PlaceAPI]` on the section holding Region.bar and the class Rails (wealth, ready, good, cheap).
- Tunnel/Stand has `variable [PlaceAPI] [SQ.Passage]` before stand and stood. stood fills wealth with Station.warm,
  ready with the definability tactic and rich_send / penalty_expense, good with stand, cheap with expense_vertical.
- VF/Setups' private diffJob takes `[PlaceAPI]` and applies its field diffLog_le, statement 7 of LDE I 3.8(b).

## 5. Sources and page locators

M1 is OAI26BSD: the same key, URL and sha256 as in the Part I, MinimalCostLifts and SCQ manifests. Printed pages equal
page positions; each was checked against its running head:
- the standing hypotheses of Theorem 4.14 (filed l.5767–5773) are the paragraph before Definition 4.11, OAI26BSD lines
  6013–6021, on p. 122 (running head "122 …" at line 6012);
- Theorem 4.14 opens at line 6062 on p. 123 (head "… 123" at line 6061); (L) at line 6066; (R) at line 6107, the last
  line of p. 123, continuing on p. 124 (page marker at line 6108); (G) at line 6118 on p. 124 (p. 125 starts at line
  6154);
- Definition 5.10 at line 15716, p. 316 (head at line 15673);
- Definition 5.11 at line 15731 and Definition 5.13 at line 15756, p. 317 (head at line 15722);
- Proposition 5.14 at line 15769, p. 318 (head at line 15768).

The filed `l.N` numbers come from another extraction (its Theorem 4.14 is at l.5814, ours at line 6062). C2 drops them.
The pages agree with MinimalCostLifts' brief (Definition 5.13 p. 317, Proposition 5.14 p. 318) and Part I's (Theorem
4.14 p. 123). OAI26lib is keyed in this manifest by VF/Producer.lean (sha256 5b767b09…), certified author-page. No other
text is needed.

## 6. Generality

- **G1 (the class holds).** The filing itself says the collection has a closed term for the class. The design of
  LocalDifferentsThroughEmbeddings states it as §3.8(g), T1 (`placeAPI`, RC/Place/Complete.lean), with statement 7 from
  Tau Ceti's local different exponent bound. In this part the class enters only through 1.1(a) (statement 7) and
  through everything built on fix(z) and vf. Discharging it gives every "given the class" item outright. Part I's G1
  removed the class differently, by RSS III's coherence; here the class is genuinely used (statement 7), so the
  discharge goes through §3.8(g).
- **G2 (Passage holds).** SCQ III's brief, headline 7 (§4.2): "for every station z and every setup k over z: every
  slot good at f has a carrier …; Passage holds … Hence Soundness … holds" (T1, Tr/Close.lean soundness). Passage is
  used in 2.11(e)–(h), 2.13(f), 2.14(c)–(d) and Theorems 1–2 of 3.18 only. With G1 the rail contract becomes a
  theorem. CalibrationOfShiftedHeightPartII takes the rail contract "given place data and Passage" and can drop both.
- **G3 (tolerant sublattice).** The filed route of 2.11(g) reads: at brisk, 0 ≤ₐ ε(U ⊔ V) ≤ₐ ε(U) + ε(V) − ε(U ⊓ V)
  ≤ₐ ε(U) + ε(V), and the same with ⊔ and ⊓ exchanged. Nothing in it uses R_G beyond an ordered group, a convex
  subgroup (values moderate at brisk) and a smaller convex subgroup (values tiny at brisk). G3 is that statement for
  any lattice. Checks on L = subsets of {1, 2}, K = ℤ, T = M = {0} (both order-convex subgroups):
  - f(S) = |{1} ∩ S| is modular and ≥ 0; f⁻¹(0) = {∅, {2}}, a sublattice, as G3 says.
  - The lower hypothesis is needed: f(∅) = f({1}) = f({2}) = 0 and f({1, 2}) = −1 is submodular
    (−1 + 0 ≤ 0 + 0), but f⁻¹(0) contains {1} and {2} and not their join. Here 0 ≤ f fails at {1, 2}.
  - Submodularity is needed: f(∅) = f({1}) = f({2}) = 0 and f({1, 2}) = 1 is ≥ 0 but not submodular, and again the
    join leaves f⁻¹(0).
- **G4 (bare fixtures in 1.8).** The route of 1.8 uses SBS §15 (c)–(f), SCQ II 1.4 (base, canon under base) and 1.5
  (tax′ = tax + extra·self, (iii)), none of which reads P(1/2). SCQ II's G1 states Layers 1–2 for bare setups.
- **Not generalised.** 1.1–1.6 and 2.9–2.15 concern one archive's named sizes. 1.7 (1) only has the form of a
  Moreau–Yosida penalty: its values are in R_G, its distance is on images, and the filing states no identification;
  a general identity (penalised infimum = Moreau–Yosida envelope of the fibrewise infimum) would hold over EReal but is
  not an instance-generalisation of the filed object, so I did not make it a target.

Checks of filed arithmetic (by hand, all consistent): 1.1(e) m + 5 < 100000000 and m + 6 < 200000000 for m < 90000000;
1.3 endpoint −A + 2N·(A/N) = A, zero at k = N, 2N + 1 points, Wide ⇒ Sized as 1/x ≤ Q_10000000/Q_1000001; 1.6(a) the
four error terms (2·Q_3000000·wick^(1/10), 2·wick^(3/2), 2·wick^(13/2)/Q_2000000, 2·wick^(19/10)/Q_2000000^(1/4)) from
a_hi = Q_2000000, ℓ_hi = 1/Q_3000000, t_hi = √wick and the low-palette ranges; 1.6(e) R = QS_40000005 for vf; 2.9(b)
wick²·δ/8 ≤ ν_s ≤ 2·wick²·Q_20000000 and 1/υ_r ≤ 8/(wick³·δ); 2.10(g1)–(g5) and (g3) allowance ≤ 5·Q_4200·υ_r on both
sides; 2.14(d) D(send U, send V) = dim send(U ⊔ V) − J(U, V) − dim send V, as send U ⊔ send V ≤ send(U ⊔ V).

## 7. Consumers

A script (scratch `tools/cites.py`) scanned the saved bodies, cut before the form's JSON copy, for
"SimultaneousVerticalRestrictionPartII", "SVR II" (not III) and, in the family's own bodies, "Part II". A
`gh issue list --search` for the family name returned 15 issues; the scan found citations in five:
- SVR III (#46491, 58 hits), SVR IV (#46554, 26), STF VI (#46808, 8), SmoothedRampStatesPartIII (#47025, 7) and
  CalibrationOfShiftedHeightPartII (#47029, 13). The ids are in the brief's Consumers; every cited id exists in the
  filed text.
- #46449, #46830, #47125, #47367, #47618, #47658, #46270, #46360, #46405 and #46648 matched the search but cite only
  Part I or the family name.

## 8. Untrusted text

Nothing in the issue bodies, briefs, supplier READMEs, library files or the manuscript asked me to run a command or to
change how I work. The filed text was treated as data throughout.

## 9. Why `part-ii`

The target is the second part of the roadmap whose first part (#46177) is triaged as a new design. Part I holds the
tools and assigns the statement, regions and rails to this part; this part uses Part I's main station, P ⊗ 1, Test(E, p)
and the low palette, and is consumed by Parts III–IV. It continues the base in its own direction, so it is a Part II.
None of its objects is owned anywhere; the near objects (bars and tubes, pools, setups and Passage, the class of place
data, Moreau–Yosida, submodularity) are cited. The filed name is free.
